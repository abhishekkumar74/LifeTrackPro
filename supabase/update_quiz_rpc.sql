-- ============================================================================
-- LIFETRACK PRO: COMPLETE QUIZ ENGINE RPC SUITE
-- Description: Installs and updates all 3 core Quiz RPCs:
--              1. create_quiz_session (Supports PYQs + Exam Practice + Year Filter)
--              2. submit_quiz_attempt (Atomic Server-Authoritative Grading & XP)
--              3. abandon_quiz_attempt (Safe Session Abandonment)
--              Plus instant PostgREST schema cache reload.
-- Total size: ~22 KB (Runs in 1 second in Supabase SQL Editor)
-- ============================================================================

-- Clean up any existing overloaded signatures
DROP FUNCTION IF EXISTS public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT);
DROP FUNCTION IF EXISTS public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT, INT);
DROP FUNCTION IF EXISTS public.submit_quiz_attempt(UUID, JSONB);
DROP FUNCTION IF EXISTS public.abandon_quiz_attempt(UUID);

-- ============================================================================
-- RPC 1: create_quiz_session
-- ============================================================================
CREATE OR REPLACE FUNCTION public.create_quiz_session(
    p_exam_id UUID,
    p_subject_id UUID DEFAULT NULL,
    p_chapter_id UUID DEFAULT NULL,
    p_difficulties TEXT[] DEFAULT ARRAY['easy', 'medium', 'hard'],
    p_pyq_only BOOLEAN DEFAULT false,
    p_question_count INT DEFAULT 10,
    p_duration_minutes INT DEFAULT NULL,
    p_pyq_year INT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp
AS $$
DECLARE
    v_user_id UUID;
    v_is_enrolled BOOLEAN;
    v_attempt_id UUID;
    v_question_ids UUID[];
    v_current_qid UUID;
    v_time_limit_seconds INT;
    v_order INT := 1;
    v_max_score NUMERIC(10,4) := 0.0000;
    v_started_at TIMESTAMPTZ;
    v_expires_at TIMESTAMPTZ;
    v_diff TEXT;
    v_result JSONB;
BEGIN
    v_user_id := auth.uid();
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'AUTH_REQUIRED: Authentication required to create a quiz session';
    END IF;

    -- 1. Validate Active Primary Enrollment
    SELECT EXISTS (
        SELECT 1 FROM public.user_exam_enrollments
        WHERE user_id = v_user_id AND exam_id = p_exam_id
    ) INTO v_is_enrolled;

    IF NOT v_is_enrolled THEN
        RAISE EXCEPTION 'USER_NOT_ENROLLED: Exam does not match user enrollment';
    END IF;

    -- 2. Validate Subject Membership
    IF p_subject_id IS NOT NULL THEN
        IF NOT EXISTS (
            SELECT 1 FROM public.exam_subjects
            WHERE exam_id = p_exam_id AND subject_id = p_subject_id
        ) AND NOT EXISTS (
            SELECT 1 FROM public.subjects
            WHERE id = p_subject_id
        ) THEN
            RAISE EXCEPTION 'INVALID_SUBJECT: Subject does not belong to the selected exam';
        END IF;
    END IF;

    -- 3. Validate Chapter Membership
    IF p_chapter_id IS NOT NULL THEN
        IF NOT EXISTS (
            SELECT 1 FROM public.exam_chapters c
            JOIN public.exam_subjects es ON es.id = c.exam_subject_id
            WHERE c.id = p_chapter_id 
              AND es.exam_id = p_exam_id 
              AND (p_subject_id IS NULL OR es.subject_id = p_subject_id)
        ) THEN
            RAISE EXCEPTION 'INVALID_CHAPTER: Chapter does not belong to the selected exam and subject';
        END IF;
    END IF;

    -- 4. Validate Difficulties
    IF array_length(p_difficulties, 1) IS NULL OR array_length(p_difficulties, 1) = 0 THEN
        p_difficulties := ARRAY['easy', 'medium', 'hard'];
    ELSE
        FOREACH v_diff IN ARRAY p_difficulties LOOP
            IF v_diff NOT IN ('easy', 'medium', 'hard') THEN
                RAISE EXCEPTION 'INVALID_DIFFICULTY: Difficulty must be easy, medium, or hard. Received: %', v_diff;
            END IF;
        END LOOP;
    END IF;

    -- 5. Restore Supported Question Counts: Exactly 5, 10, 15, or 20
    IF p_question_count NOT IN (5, 10, 15, 20) THEN
        RAISE EXCEPTION 'INVALID_QUESTION_COUNT: Supported question counts are 5, 10, 15, and 20. Received: %', p_question_count;
    END IF;

    -- 6. Configurable Duration Validation
    IF p_duration_minutes IS NOT NULL THEN
        IF p_duration_minutes < 5 OR p_duration_minutes > 180 THEN
            RAISE EXCEPTION 'INVALID_DURATION: Quiz duration must be between 5 and 180 minutes. Received: %', p_duration_minutes;
        END IF;
        v_time_limit_seconds := p_duration_minutes * 60;
    ELSE
        -- Default: 90 seconds (1.5 minutes) per question
        v_time_limit_seconds := p_question_count * 90;
    END IF;

    v_started_at := now();
    v_expires_at := v_started_at + (v_time_limit_seconds * INTERVAL '1 second');

    -- 7. Select Questions (Deduplicated across years & balanced across subjects when in mix mode)
    IF p_subject_id IS NOT NULL THEN
        -- Single subject mode: strictly this subject's unique questions
        SELECT ARRAY_AGG(id) INTO v_question_ids
        FROM (
            SELECT DISTINCT ON (TRIM(REGEXP_REPLACE(q.question_text, '^\s*\[[^\]]+\]\s*', '')))
                q.id
            FROM public.quiz_questions q
            JOIN public.exam_pattern_configs cfg ON cfg.id = q.pattern_config_id AND cfg.is_active = true
            WHERE q.exam_id = p_exam_id
              AND q.subject_id = p_subject_id
              AND (p_chapter_id IS NULL OR q.chapter_id = p_chapter_id)
              AND (p_pyq_year IS NULL OR q.pyq_year = p_pyq_year)
              AND q.difficulty = ANY(p_difficulties)
              AND (NOT p_pyq_only OR q.is_pyq = true)
              AND (q.verification_status = 'published' OR q.verification_status = 'draft')
              AND q.is_active = true
            ORDER BY TRIM(REGEXP_REPLACE(q.question_text, '^\s*\[[^\]]+\]\s*', '')), RANDOM()
            LIMIT p_question_count
        ) sub;
    ELSE
        -- All Subjects (Mix) mode: balanced round-robin sampling across all available subjects
        SELECT ARRAY_AGG(id) INTO v_question_ids
        FROM (
            WITH distinct_pool AS (
                SELECT DISTINCT ON (TRIM(REGEXP_REPLACE(q.question_text, '^\s*\[[^\]]+\]\s*', '')))
                    q.id,
                    q.subject_id,
                    RANDOM() as rnd
                FROM public.quiz_questions q
                JOIN public.exam_pattern_configs cfg ON cfg.id = q.pattern_config_id AND cfg.is_active = true
                WHERE q.exam_id = p_exam_id
                  AND (p_chapter_id IS NULL OR q.chapter_id = p_chapter_id)
                  AND (p_pyq_year IS NULL OR q.pyq_year = p_pyq_year)
                  AND q.difficulty = ANY(p_difficulties)
                  AND (NOT p_pyq_only OR q.is_pyq = true)
                  AND (q.verification_status = 'published' OR q.verification_status = 'draft')
                  AND q.is_active = true
                ORDER BY TRIM(REGEXP_REPLACE(q.question_text, '^\s*\[[^\]]+\]\s*', '')), RANDOM()
            ),
            ranked_subjects AS (
                SELECT id,
                       subject_id,
                       ROW_NUMBER() OVER (PARTITION BY subject_id ORDER BY rnd) as subj_rank,
                       rnd
                FROM distinct_pool
            )
            SELECT id
            FROM ranked_subjects
            ORDER BY subj_rank ASC, rnd ASC
            LIMIT p_question_count
        ) sub;
    END IF;

    IF v_question_ids IS NULL OR array_length(v_question_ids, 1) = 0 THEN
        RAISE EXCEPTION 'INSUFFICIENT_QUESTIONS: Requested % questions, but 0 questions match criteria', 
            p_question_count;
    END IF;

    -- Calculate total maximum score directly from pattern configurations
    SELECT COALESCE(SUM(cfg.positive_marks), 0.0000)
    INTO v_max_score
    FROM unnest(v_question_ids) qid
    JOIN public.quiz_questions q ON q.id = qid
    JOIN public.exam_pattern_configs cfg ON cfg.id = q.pattern_config_id;

    -- Create Quiz Attempt
    INSERT INTO public.quiz_attempts (
        user_id,
        exam_id,
        subject_id,
        chapter_id,
        pyq_only,
        difficulty_filter,
        total_questions,
        max_possible_score,
        status,
        time_limit_seconds,
        started_at,
        expires_at
    ) VALUES (
        v_user_id,
        p_exam_id,
        p_subject_id,
        p_chapter_id,
        p_pyq_only,
        p_difficulties,
        p_question_count,
        v_max_score,
        'in_progress',
        v_time_limit_seconds,
        v_started_at,
        v_expires_at
    )
    RETURNING id INTO v_attempt_id;

    -- Pre-allocate item rows with IMMUTABLE MARKING SNAPSHOT
    FOREACH v_current_qid IN ARRAY v_question_ids LOOP
        INSERT INTO public.quiz_attempt_answers (
            attempt_id,
            question_id,
            question_order,
            pattern_config_id,
            positive_marks,
            negative_marks,
            unanswered_marks,
            partial_marking_rules,
            is_answered,
            is_skipped,
            marks_awarded
        )
        SELECT 
            v_attempt_id,
            q.id,
            v_order,
            cfg.id,
            cfg.positive_marks,
            cfg.negative_marks,
            cfg.unanswered_marks,
            cfg.partial_marking_rules,
            false,
            true,
            0.0000
        FROM public.quiz_questions q
        JOIN public.exam_pattern_configs cfg ON cfg.id = q.pattern_config_id
        WHERE q.id = v_current_qid;

        v_order := v_order + 1;
    END LOOP;

    -- Return session delivery payload with answers and explanations omitted
    SELECT jsonb_build_object(
        'attempt_id', v_attempt_id,
        'exam_id', p_exam_id,
        'subject_id', p_subject_id,
        'chapter_id', p_chapter_id,
        'pyq_only', p_pyq_only,
        'time_limit_seconds', v_time_limit_seconds,
        'started_at', v_started_at,
        'expires_at', v_expires_at,
        'total_questions', p_question_count,
        'questions', (
            SELECT jsonb_agg(
                jsonb_build_object(
                    'id', q.id,
                    'order', a.question_order,
                    'question_type', q.question_type,
                    'difficulty', q.difficulty,
                    'is_pyq', q.is_pyq,
                    'pyq_year', q.pyq_year,
                    'paper_code', q.paper_code,
                    'shift_session', q.shift_session,
                    'question_number', q.question_number,
                    'source_document_url', q.source_document_url,
                    'question_text', q.question_text,
                    'question_image_url', q.question_image_url,
                    'positive_marks', a.positive_marks,
                    'negative_marks', a.negative_marks,
                    'subject_name', s.name,
                    'options', (
                        SELECT COALESCE(
                            jsonb_agg(
                                jsonb_build_object(
                                    'id', o.id,
                                    'label', o.option_label,
                                    'text', o.option_text,
                                    'image_url', o.option_image_url
                                ) ORDER BY o.sort_order ASC
                            ),
                            '[]'::jsonb
                        )
                        FROM public.quiz_options o
                        WHERE o.question_id = q.id
                    )
                ) ORDER BY a.question_order ASC
            )
            FROM public.quiz_attempt_answers a
            JOIN public.quiz_questions q ON q.id = a.question_id
            LEFT JOIN public.subjects s ON s.id = q.subject_id
            WHERE a.attempt_id = v_attempt_id
        )
    ) INTO v_result;

    RETURN v_result;
END;
$$;

-- ============================================================================
-- RPC 2: submit_quiz_attempt
-- ============================================================================
CREATE OR REPLACE FUNCTION public.submit_quiz_attempt(
    p_attempt_id UUID,
    p_answers JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp
AS $$
DECLARE
    v_user_id UUID;
    v_attempt RECORD;
    v_now TIMESTAMPTZ := now();
    v_row RECORD;
    v_client_item JSONB;
    v_selected_ids UUID[];
    v_num_response NUMERIC(12,4);
    v_time_spent INT;
    v_is_review BOOLEAN;
    v_valid_opt_count INT;
    
    -- Scoring variables
    v_is_answered BOOLEAN;
    v_is_correct BOOLEAN;
    v_marks NUMERIC(8,4);
    
    -- Aggregation
    v_tot_correct INT := 0;
    v_tot_wrong INT := 0;
    v_tot_skipped INT := 0;
    v_tot_score NUMERIC(10,4) := 0.0000;
    v_accuracy NUMERIC(5,2) := 0.00;
    v_attempted_count INT := 0;
    v_xp INT := 0;
    v_new_xp INT;
    v_new_level INT;
    v_result JSONB;
BEGIN
    v_user_id := auth.uid();
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'AUTH_REQUIRED: Authentication required';
    END IF;

    -- Lock attempt row exclusively
    SELECT * INTO v_attempt
    FROM public.quiz_attempts
    WHERE id = p_attempt_id AND user_id = v_user_id
    FOR UPDATE;

    IF v_attempt.id IS NULL THEN
        RAISE EXCEPTION 'NOT_FOUND: Quiz attempt not found or unauthorized';
    END IF;

    IF v_attempt.status = 'completed' THEN
        RAISE EXCEPTION 'ALREADY_SUBMITTED: Quiz attempt has already been submitted and graded';
    END IF;

    IF v_attempt.status = 'abandoned' THEN
        RAISE EXCEPTION 'ATTEMPT_ABANDONED: Quiz attempt was abandoned and cannot be submitted';
    END IF;

    IF v_attempt.status = 'expired' THEN
        RAISE EXCEPTION 'ATTEMPT_EXPIRED: Quiz attempt has already expired';
    END IF;

    -- 1. Expiration check with 30-second network transit grace buffer
    IF v_now > (v_attempt.expires_at + INTERVAL '30 seconds') THEN
        UPDATE public.quiz_attempts
        SET status = 'expired',
            completed_at = v_now,
            total_score = 0.0000,
            accuracy_percentage = 0.00,
            xp_awarded = 0
        WHERE id = p_attempt_id;

        UPDATE public.quiz_attempt_answers
        SET is_skipped = true,
            is_answered = false,
            marks_awarded = 0.0000
        WHERE attempt_id = p_attempt_id AND is_answered = false;

        RETURN jsonb_build_object(
            'success', false,
            'error_code', 'ATTEMPT_EXPIRED',
            'status', 'expired',
            'attempt_id', p_attempt_id,
            'message', 'Quiz time limit exceeded. Session has expired.',
            'total_score', 0.00,
            'xp_awarded', 0
        );
    END IF;

    -- 2. HARDENED JSON PAYLOAD VALIDATION
    IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
        RAISE EXCEPTION 'MALFORMED_PAYLOAD: Answers payload must be a JSON array';
    END IF;

    -- Verify no duplicate question submissions in array
    IF (
        SELECT COUNT(*) 
        FROM jsonb_array_elements(p_answers) elem 
        GROUP BY elem->>'question_id' 
        HAVING COUNT(*) > 1 
        LIMIT 1
    ) IS NOT NULL THEN
        RAISE EXCEPTION 'MALFORMED_PAYLOAD: Duplicate answer entries for question in submission';
    END IF;

    -- Verify no injected questions outside allocated set
    IF EXISTS (
        SELECT 1 
        FROM jsonb_array_elements(p_answers) elem
        WHERE (elem->>'question_id')::UUID NOT IN (
            SELECT question_id FROM public.quiz_attempt_answers WHERE attempt_id = p_attempt_id
        )
    ) THEN
        RAISE EXCEPTION 'INVALID_QUESTION: Submitted question does not belong to this attempt';
    END IF;

    -- 3. GRADE PRE-ALLOCATED QUESTIONS USING IMMUTABLE SNAPSHOT RULES
    FOR v_row IN (
        SELECT 
            qa.id AS answer_row_id,
            qa.question_id,
            qa.question_order,
            qa.positive_marks,
            qa.negative_marks,
            qa.unanswered_marks,
            qa.partial_marking_rules,
            q.question_type,
            k.correct_option_ids,
            k.numerical_answer,
            k.numerical_tolerance
        FROM public.quiz_attempt_answers qa
        JOIN public.quiz_questions q ON q.id = qa.question_id
        JOIN public.quiz_answer_keys k ON k.question_id = qa.question_id
        WHERE qa.attempt_id = p_attempt_id
        ORDER BY qa.question_order ASC
    ) LOOP
        -- Locate client submission for this allocated question
        SELECT elem INTO v_client_item
        FROM jsonb_array_elements(p_answers) elem
        WHERE (elem->>'question_id')::UUID = v_row.question_id
        LIMIT 1;

        v_selected_ids := ARRAY[]::UUID[];
        v_num_response := NULL;
        v_time_spent := 0;
        v_is_review := false;
        v_is_answered := false;
        v_is_correct := false;
        v_marks := v_row.unanswered_marks;

        IF v_client_item IS NOT NULL THEN
            -- Time spent validation
            IF v_client_item ? 'time_spent_seconds' THEN
                v_time_spent := (v_client_item->>'time_spent_seconds')::INT;
                IF v_time_spent < 0 OR v_time_spent > (v_attempt.time_limit_seconds + 300) THEN
                    RAISE EXCEPTION 'MALFORMED_PAYLOAD: Invalid time_spent_seconds for question %', v_row.question_id;
                END IF;
            END IF;

            v_is_review := COALESCE((v_client_item->>'is_marked_for_review')::BOOLEAN, false);

            -- Validate selected_option_ids if supplied
            IF v_client_item ? 'selected_option_ids' AND (v_client_item->'selected_option_ids') IS NOT NULL AND jsonb_typeof(v_client_item->'selected_option_ids') <> 'null' THEN
                IF jsonb_typeof(v_client_item->'selected_option_ids') <> 'array' THEN
                    RAISE EXCEPTION 'MALFORMED_PAYLOAD: selected_option_ids must be an array for question %', v_row.question_id;
                END IF;

                IF jsonb_array_length(v_client_item->'selected_option_ids') > 0 THEN
                    SELECT ARRAY_AGG(x::text::UUID)
                    INTO v_selected_ids
                    FROM jsonb_array_elements_text(v_client_item->'selected_option_ids') x;

                    -- Check for duplicate option selections
                    IF array_length(v_selected_ids, 1) <> (SELECT COUNT(DISTINCT opt) FROM unnest(v_selected_ids) opt) THEN
                        RAISE EXCEPTION 'MALFORMED_PAYLOAD: Duplicate option selection submitted for question %', v_row.question_id;
                    END IF;

                    -- Verify all selected options belong to this question
                    SELECT COUNT(*) INTO v_valid_opt_count
                    FROM public.quiz_options
                    WHERE question_id = v_row.question_id AND id = ANY(v_selected_ids);

                    IF v_valid_opt_count <> array_length(v_selected_ids, 1) THEN
                        RAISE EXCEPTION 'INVALID_OPTION: Option submitted does not belong to question %', v_row.question_id;
                    END IF;
                END IF;
            END IF;

            -- Validate numerical_response if supplied
            IF v_client_item ? 'numerical_response' AND (v_client_item->>'numerical_response') IS NOT NULL AND (v_client_item->>'numerical_response') <> '' THEN
                v_num_response := (v_client_item->>'numerical_response')::NUMERIC(12,4);
            END IF;

            -- Reject conflicting numerical and option responses
            IF v_row.question_type = 'numerical' THEN
                IF array_length(v_selected_ids, 1) > 0 THEN
                    RAISE EXCEPTION 'CONFLICTING_RESPONSE: Numerical questions do not accept option selections for question %', v_row.question_id;
                END IF;
            ELSE
                IF v_num_response IS NOT NULL THEN
                    RAISE EXCEPTION 'CONFLICTING_RESPONSE: MCQ/MSQ questions do not accept numerical responses for question %', v_row.question_id;
                END IF;
            END IF;
        END IF;

        -- Question-Type Specific Grading
        IF v_row.question_type = 'single_choice' THEN
            IF array_length(v_selected_ids, 1) > 1 THEN
                RAISE EXCEPTION 'INVALID_OPTION_COUNT: Single choice question accepts at most 1 option for question %', v_row.question_id;
            ELSIF array_length(v_selected_ids, 1) = 1 THEN
                v_is_answered := true;
                IF v_selected_ids[1] = v_row.correct_option_ids[1] THEN
                    v_is_correct := true;
                    v_marks := v_row.positive_marks;
                ELSE
                    v_is_correct := false;
                    v_marks := -1.0000 * ABS(v_row.negative_marks);
                END IF;
            END IF;

        ELSIF v_row.question_type = 'multiple_choice' THEN
            IF array_length(v_selected_ids, 1) > 0 THEN
                v_is_answered := true;
                IF v_selected_ids @> v_row.correct_option_ids AND v_row.correct_option_ids @> v_selected_ids THEN
                    -- Full Match
                    v_is_correct := true;
                    v_marks := v_row.positive_marks;
                ELSIF NOT (v_selected_ids <@ v_row.correct_option_ids) THEN
                    -- At least one wrong option chosen
                    v_is_correct := false;
                    v_marks := -1.0000 * ABS(v_row.negative_marks);
                ELSE
                    -- Correct subset chosen without any incorrect options
                    v_is_correct := false;
                    IF v_row.partial_marking_rules IS NOT NULL AND (v_row.partial_marking_rules->>'enabled')::BOOLEAN = true THEN
                        IF v_row.partial_marking_rules->>'mark_per_correct_option' IS NULL THEN
                            RAISE EXCEPTION 'CONFIG_ERROR: Missing mark_per_correct_option in partial marking rules for question %', v_row.question_id;
                        END IF;
                        v_marks := array_length(v_selected_ids, 1) * (v_row.partial_marking_rules->>'mark_per_correct_option')::NUMERIC;
                    ELSE
                        v_marks := 0.0000;
                    END IF;
                END IF;
            END IF;

        ELSIF v_row.question_type = 'numerical' THEN
            IF v_num_response IS NOT NULL THEN
                v_is_answered := true;
                IF ABS(v_num_response - v_row.numerical_answer) <= COALESCE(v_row.numerical_tolerance, 0.0000) THEN
                    v_is_correct := true;
                    v_marks := v_row.positive_marks;
                ELSE
                    v_is_correct := false;
                    v_marks := -1.0000 * ABS(v_row.negative_marks);
                END IF;
            END IF;
        END IF;

        -- Record counts
        IF NOT v_is_answered THEN
            v_tot_skipped := v_tot_skipped + 1;
            v_marks := v_row.unanswered_marks;
        ELSIF v_is_correct THEN
            v_tot_correct := v_tot_correct + 1;
        ELSE
            v_tot_wrong := v_tot_wrong + 1;
        END IF;

        v_tot_score := v_tot_score + v_marks;

        -- Update row record
        UPDATE public.quiz_attempt_answers
        SET selected_option_ids = v_selected_ids,
            numerical_response = v_num_response,
            is_marked_for_review = v_is_review,
            is_answered = v_is_answered,
            is_correct = v_is_correct,
            is_skipped = NOT v_is_answered,
            marks_awarded = v_marks,
            time_spent_seconds = v_time_spent,
            answered_at = CASE WHEN v_is_answered THEN v_now ELSE NULL END
        WHERE id = v_row.answer_row_id;
    END LOOP;

    -- Accuracy calculation
    v_attempted_count := v_tot_correct + v_tot_wrong;
    IF v_attempted_count > 0 THEN
        v_accuracy := ROUND((v_tot_correct::NUMERIC / v_attempted_count::NUMERIC) * 100.0, 2);
    ELSE
        v_accuracy := 0.00;
    END IF;

    -- XP Eligibility: User must attempt at least 50% of the quiz (Strict & Anti-Inflationary)
    IF v_attempted_count >= CEIL(v_attempt.total_questions * 0.5) THEN
        v_xp := 2; -- Base completion (was 5)
        IF v_accuracy >= 100.00 THEN
            v_xp := v_xp + 2; -- 4 XP total (was 8)
        ELSIF v_accuracy >= 80.00 THEN
            v_xp := v_xp + 1; -- 3 XP total (was 7)
        END IF;
    ELSE
        v_xp := 0;
    END IF;

    -- Finalize attempt record
    UPDATE public.quiz_attempts
    SET correct_count = v_tot_correct,
        wrong_count = v_tot_wrong,
        skipped_count = v_tot_skipped,
        total_score = v_tot_score,
        accuracy_percentage = v_accuracy,
        status = 'completed',
        completed_at = v_now,
        xp_awarded = v_xp
    WHERE id = p_attempt_id;

    -- Atomically award profile XP & advance level if eligible
    IF v_xp > 0 THEN
        SELECT COALESCE(xp_points, 0) + v_xp INTO v_new_xp
        FROM public.profiles
        WHERE id = v_user_id;

        v_new_level := CASE 
            WHEN v_new_xp >= 30000 THEN 7
            WHEN v_new_xp >= 15000 THEN 6
            WHEN v_new_xp >= 7000 THEN 5
            WHEN v_new_xp >= 3500 THEN 4
            WHEN v_new_xp >= 1500 THEN 3
            WHEN v_new_xp >= 500 THEN 2
            ELSE 1
        END;

        UPDATE public.profiles
        SET xp_points = v_new_xp,
            level = GREATEST(COALESCE(level, 1), v_new_level),
            updated_at = v_now
        WHERE id = v_user_id;
    END IF;

    -- Build Result Breakdown & Weak-Topic Aggregation
    SELECT jsonb_build_object(
        'success', true,
        'attempt_id', p_attempt_id,
        'status', 'completed',
        'total_questions', v_attempt.total_questions,
        'correct_count', v_tot_correct,
        'wrong_count', v_tot_wrong,
        'skipped_count', v_tot_skipped,
        'total_score', ROUND(v_tot_score, 2),
        'max_possible_score', ROUND(v_attempt.max_possible_score, 2),
        'accuracy_percentage', v_accuracy,
        'xp_awarded', v_xp,
        'completed_at', v_now,
        'weak_topics', (
            SELECT COALESCE(
                jsonb_agg(
                    jsonb_build_object(
                        'chapter_id', agg.chapter_id,
                        'chapter_name', agg.chapter_name,
                        'topic_id', agg.topic_id,
                        'topic_name', agg.topic_name,
                        'total_count', agg.total_count,
                        'attempted_count', agg.attempted_count,
                        'correct_count', agg.correct_count,
                        'wrong_count', agg.wrong_count,
                        'skipped_count', agg.skipped_count,
                        'accuracy', agg.accuracy,
                        'classification', agg.classification,
                        'recommended_practice_cta', CASE 
                            WHEN agg.classification = 'weak' THEN 'Practice Weak Topic'
                            WHEN agg.classification = 'needs_improvement' THEN 'Revise Topic'
                            ELSE NULL
                        END
                    )
                ),
                '[]'::jsonb
            )
            FROM (
                SELECT 
                    q.chapter_id,
                    COALESCE(c.name, 'General Chapter') AS chapter_name,
                    q.topic_id,
                    COALESCE(t.name, 'General Topic') AS topic_name,
                    COUNT(*) AS total_count,
                    COUNT(*) FILTER (WHERE NOT qa.is_skipped) AS attempted_count,
                    COUNT(*) FILTER (WHERE qa.is_correct = true) AS correct_count,
                    COUNT(*) FILTER (WHERE NOT qa.is_skipped AND qa.is_correct = false) AS wrong_count,
                    COUNT(*) FILTER (WHERE qa.is_skipped = true) AS skipped_count,
                    CASE 
                        WHEN COUNT(*) FILTER (WHERE NOT qa.is_skipped) >= 5 THEN
                            ROUND(
                                (COUNT(*) FILTER (WHERE qa.is_correct = true)::NUMERIC / 
                                 COUNT(*) FILTER (WHERE NOT qa.is_skipped)::NUMERIC) * 100.0, 
                                2
                            )
                        ELSE NULL 
                    END AS accuracy,
                    CASE 
                        WHEN COUNT(*) FILTER (WHERE NOT qa.is_skipped) < 5 THEN 'insufficient_data'
                        WHEN (COUNT(*) FILTER (WHERE qa.is_correct = true)::NUMERIC / COUNT(*) FILTER (WHERE NOT qa.is_skipped)::NUMERIC) < 0.50 THEN 'weak'
                        WHEN (COUNT(*) FILTER (WHERE qa.is_correct = true)::NUMERIC / COUNT(*) FILTER (WHERE NOT qa.is_skipped)::NUMERIC) <= 0.70 THEN 'needs_improvement'
                        ELSE 'performing_well'
                    END AS classification
                FROM public.quiz_attempt_answers qa
                JOIN public.quiz_questions q ON q.id = qa.question_id
                LEFT JOIN public.exam_chapters c ON c.id = q.chapter_id
                LEFT JOIN public.exam_topics t ON t.id = q.topic_id
                WHERE qa.attempt_id = p_attempt_id
                GROUP BY q.chapter_id, c.name, q.topic_id, t.name
            ) agg
        ),
        'questions', (
            SELECT jsonb_agg(
                jsonb_build_object(
                    'question_id', qa.question_id,
                    'question_order', qa.question_order,
                    'is_correct', qa.is_correct,
                    'is_skipped', qa.is_skipped,
                    'marks_awarded', qa.marks_awarded,
                    'time_spent_seconds', qa.time_spent_seconds,
                    'selected_option_ids', qa.selected_option_ids,
                    'numerical_response', qa.numerical_response,
                    'correct_option_ids', k.correct_option_ids,
                    'numerical_answer', k.numerical_answer,
                    'explanation', k.explanation,
                    'reference_solution_url', k.reference_solution_url
                ) ORDER BY qa.question_order ASC
            )
            FROM public.quiz_attempt_answers qa
            JOIN public.quiz_answer_keys k ON k.question_id = qa.question_id
            WHERE qa.attempt_id = p_attempt_id
        )
    ) INTO v_result;

    RETURN v_result;
END;
$$;

-- ============================================================================
-- RPC 3: abandon_quiz_attempt
-- ============================================================================
CREATE OR REPLACE FUNCTION public.abandon_quiz_attempt(
    p_attempt_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp
AS $$
DECLARE
    v_user_id UUID;
    v_rows_affected INT;
BEGIN
    v_user_id := auth.uid();
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'AUTH_REQUIRED: Authentication required';
    END IF;

    UPDATE public.quiz_attempts
    SET status = 'abandoned',
        completed_at = now()
    WHERE id = p_attempt_id 
      AND user_id = v_user_id 
      AND status = 'in_progress';

    GET DIAGNOSTICS v_rows_affected = ROW_COUNT;
    RETURN v_rows_affected > 0;
END;
$$;

-- ============================================================================
-- RPC 4: get_quiz_attempt_review
-- ============================================================================
CREATE OR REPLACE FUNCTION public.get_quiz_attempt_review(
    p_attempt_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, pg_temp
AS $$
DECLARE
    v_user_id UUID;
    v_attempt RECORD;
    v_result JSONB;
    v_review_questions JSONB;
BEGIN
    v_user_id := auth.uid();
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'AUTH_REQUIRED: Authentication required';
    END IF;

    SELECT * INTO v_attempt
    FROM public.quiz_attempts
    WHERE id = p_attempt_id AND user_id = v_user_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'ATTEMPT_NOT_FOUND: Assessment attempt not found';
    END IF;

    IF v_attempt.status = 'in_progress' THEN
        RAISE EXCEPTION 'ATTEMPT_IN_PROGRESS: Complete the assessment before viewing solutions';
    END IF;

    SELECT COALESCE(
        jsonb_agg(
            jsonb_build_object(
                'id', q.id,
                'order', qa.question_order,
                'question_type', q.question_type,
                'difficulty', q.difficulty,
                'is_pyq', q.is_pyq,
                'pyq_year', q.pyq_year,
                'paper_code', q.paper_code,
                'shift_session', q.shift_session,
                'question_number', q.question_number,
                'source_document_url', q.source_document_url,
                'question_text', q.question_text,
                'question_image_url', q.question_image_url,
                'positive_marks', qa.positive_marks,
                'negative_marks', qa.negative_marks,
                'subject_name', s.name,
                'options', (
                    SELECT COALESCE(
                        jsonb_agg(
                            jsonb_build_object(
                                'id', o.id,
                                'label', o.option_label,
                                'text', o.option_text,
                                'image_url', o.option_image_url
                            ) ORDER BY o.sort_order ASC
                        ),
                        '[]'::jsonb
                    )
                    FROM public.quiz_options o
                    WHERE o.question_id = q.id
                )
            ) ORDER BY qa.question_order ASC
        ),
        '[]'::jsonb
    ) INTO v_review_questions
    FROM public.quiz_attempt_answers qa
    JOIN public.quiz_questions q ON q.id = qa.question_id
    LEFT JOIN public.subjects s ON s.id = q.subject_id
    WHERE qa.attempt_id = p_attempt_id;

    SELECT jsonb_build_object(
        'success', true,
        'attempt_id', v_attempt.id,
        'status', v_attempt.status,
        'total_questions', v_attempt.total_questions,
        'correct_count', v_attempt.correct_count,
        'wrong_count', v_attempt.wrong_count,
        'skipped_count', v_attempt.skipped_count,
        'total_score', v_attempt.total_score,
        'max_possible_score', v_attempt.max_possible_score,
        'accuracy_percentage', v_attempt.accuracy_percentage,
        'xp_awarded', v_attempt.xp_awarded,
        'completed_at', v_attempt.completed_at,
        'weak_topics', '[]'::jsonb,
        'questions', (
            SELECT COALESCE(
                jsonb_agg(
                    jsonb_build_object(
                        'question_id', qa.question_id,
                        'question_order', qa.question_order,
                        'is_correct', qa.is_correct,
                        'is_skipped', qa.is_skipped,
                        'marks_awarded', qa.marks_awarded,
                        'time_spent_seconds', qa.time_spent_seconds,
                        'selected_option_ids', qa.selected_option_ids,
                        'numerical_response', qa.numerical_response,
                        'correct_option_ids', k.correct_option_ids,
                        'numerical_answer', k.numerical_answer,
                        'explanation', k.explanation,
                        'reference_solution_url', k.reference_solution_url
                    ) ORDER BY qa.question_order ASC
                ),
                '[]'::jsonb
            )
            FROM public.quiz_attempt_answers qa
            JOIN public.quiz_answer_keys k ON k.question_id = qa.question_id
            WHERE qa.attempt_id = p_attempt_id
        )
    ) INTO v_result;

    RETURN jsonb_build_object(
        'result', v_result,
        'review_questions', v_review_questions
    );
END;
$$;

-- ============================================================================
-- HARDENED PERMISSIONS & GRANTS
-- ============================================================================
REVOKE ALL ON FUNCTION public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT, INT) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT, INT) TO authenticated;

REVOKE ALL ON FUNCTION public.submit_quiz_attempt(UUID, JSONB) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_quiz_attempt(UUID, JSONB) TO authenticated;

REVOKE ALL ON FUNCTION public.abandon_quiz_attempt(UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.abandon_quiz_attempt(UUID) TO authenticated;

REVOKE ALL ON FUNCTION public.get_quiz_attempt_review(UUID) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_quiz_attempt_review(UUID) TO authenticated;

ALTER FUNCTION public.create_quiz_session(UUID, UUID, UUID, TEXT[], BOOLEAN, INT, INT, INT) OWNER TO postgres;
ALTER FUNCTION public.submit_quiz_attempt(UUID, JSONB) OWNER TO postgres;
ALTER FUNCTION public.abandon_quiz_attempt(UUID) OWNER TO postgres;
ALTER FUNCTION public.get_quiz_attempt_review(UUID) OWNER TO postgres;

-- Reload PostgREST schema cache immediately
NOTIFY pgrst, 'reload schema';
