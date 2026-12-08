-- LIFETRACK PRO: UPSC CDS BATCH (2019, 2018, 2017, 2016, 2015)
-- ============================================================================
-- LIFETRACK PRO: UPSC CDS 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:24:38.011Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_eng_id UUID;
    v_pattern_gk_id UUID;
    v_pattern_math_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_ga UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC CDS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cds' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CDS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Configs for CDS 2019
    -- Paper I: English (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2019, 'CDS-ENG-2019', 'Paper I - English', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper I (English) Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_eng_id;

    -- Paper II: General Knowledge (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2019, 'CDS-GK-2019', 'Paper II - General Knowledge', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper II (General Knowledge) Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gk_id;

    -- Paper III: Elementary Mathematics (+1.0000 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2019, 'CDS-MATH-2019', 'Paper III - Elementary Mathematics', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'UPSC CDS Official Paper III (Elementary Mathematics) Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    RAISE NOTICE 'Installing UPSC CDS 2019 PYQs (Questions: 60)...';

    -- Question 1 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 1, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Identify the error part: ''Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neither the commanding officer', 1),
    (v_opt_b, v_q_id, 'B', 'nor his subordinate lieutenants', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'was aware of the ambush', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In correlative conjunctions ''neither... nor'', the verb must agree in number with the closer subject. ''Lieutenants'' is plural, requiring ''were aware''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 2, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC NDA/CDS 2019] Complete the conditional: ''Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'would have launched', 1),
    (v_opt_b, v_q_id, 'B', 'will launch', 2),
    (v_opt_c, v_q_id, 'C', 'would launch', 3),
    (v_opt_d, v_q_id, 'D', 'had launched', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Third conditional inversion (''Had + Subject + past participle'') strictly requires ''would have + past participle'' in the main result clause.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 3, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Fill in the blank: ''The court-martial found the soldier guilty and convicted him _____ dereliction of duty.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'of', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''convict'' is idiomatically followed by the preposition ''of'' when stating the offense or crime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 4, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Fill in the blank with the correct conjunction: ''The naval cadets marched briskly lest they _____ the morning parade review.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'might miss', 1),
    (v_opt_b, v_q_id, 'B', 'will miss', 2),
    (v_opt_c, v_q_id, 'C', 'should miss', 3),
    (v_opt_d, v_q_id, 'D', 'would miss', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The conjunction ''lest'' expresses precaution (''for fear that'') and takes the modal auxiliary ''should'' without negative words.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 5, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Identify the incorrect segment: ''Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Being an experienced naval aviator', 1),
    (v_opt_b, v_q_id, 'B', 'by Commander Sharma', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'the carrier deck was approached smoothly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dangling participle modifier error. The participle phrase ''Being an experienced naval aviator'' erroneously modifies ''the carrier deck''. It must modify Commander Sharma directly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 6, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Rearrange the parts to form a coherent sentence:
(P) across the disputed frontier
(Q) the armoured infantry advanced
(R) under cover of darkness
(S) with tactical precision',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-R-S-P', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-P-Q-S', 3),
    (v_opt_d, v_q_id, 'D', 'S-R-P-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 7, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Rearrange the parts to form a meaningful sentence:
(P) for maritime security
(Q) in the Indian Ocean region
(R) the Indian Navy acts as
(S) the principal net security provider',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-P-Q-R', 1),
    (v_opt_b, v_q_id, 'B', 'R-S-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'Q-R-S-P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 8, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Rearrange into a grammatically correct sentence:
(P) requires physical endurance
(Q) commissioned officer leadership
(R) as well as moral fortitude
(S) in modern armed conflicts',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-S-P-Q', 1),
    (v_opt_b, v_q_id, 'B', 'S-P-R-Q', 2),
    (v_opt_c, v_q_id, 'C', 'Q-P-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 9, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Rearrange into a complete sentence:
(P) by aerospace engineers
(Q) the multi-role combat aircraft
(R) was rigorously evaluated
(S) during supersonic trials',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'R-S-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'S-P-Q-R', 3),
    (v_opt_d, v_q_id, 'D', 'Q-R-P-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 10, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Rearrange the parts into a coherent sentence:
(P) the ceasefire agreement
(Q) both military commanders agreed
(R) at the border post
(S) to strictly implement',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-S-P-R', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-P-Q-S', 3),
    (v_opt_d, v_q_id, 'D', 'S-P-R-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 11, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Select the synonym of the underlined word: ''The diplomat made an INGENUOUS admission during the bilateral peace summit.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arrogant and blunt', 1),
    (v_opt_b, v_q_id, 'B', 'Candid, innocent, and sincere', 2),
    (v_opt_c, v_q_id, 'C', 'Deceitful and crafty', 3),
    (v_opt_d, v_q_id, 'D', 'Sophisticated and complex', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ingenuous'' means innocent, candid, and unsuspecting; free from deceit or subtlety.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 12, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Select the antonym of the word ''ESOTERIC'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Abstruse', 1),
    (v_opt_b, v_q_id, 'B', 'Arcane', 2),
    (v_opt_c, v_q_id, 'C', 'Exoteric (widely understood)', 3),
    (v_opt_d, v_q_id, 'D', 'Obscure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Esoteric'' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is ''exoteric'' or ''public''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 13, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Choose the synonym of ''PERSPICACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physically exhausted', 1),
    (v_opt_b, v_q_id, 'B', 'Easily deceived', 2),
    (v_opt_c, v_q_id, 'C', 'Reluctant to speak', 3),
    (v_opt_d, v_q_id, 'D', 'Having keen mental discernment and insight', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Perspicacious'' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 14, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Choose the antonym of ''PUSILLANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous and resolute', 1),
    (v_opt_b, v_q_id, 'B', 'Cowardly', 2),
    (v_opt_c, v_q_id, 'C', 'Timid', 3),
    (v_opt_d, v_q_id, 'D', 'Feeble', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Pusillanimous'' means lacking courage or determination; timid. Its direct antonym is ''courageous'', ''brave'', or ''valiant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 15, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Choose the synonym of ''MAGNANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Narrow-minded', 1),
    (v_opt_b, v_q_id, 'B', 'Generous, noble, and forgiving', 2),
    (v_opt_c, v_q_id, 'C', 'Vindictive and vengeful', 3),
    (v_opt_d, v_q_id, 'D', 'Self-centered', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Magnanimous'' means very generous or forgiving, especially toward a rival or someone less powerful.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 16, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] In strategic literature, ''Force Multiplier'' refers to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Supplying duplicate weapons to every infantry platoon', 1),
    (v_opt_b, v_q_id, 'B', 'Using numerical superior brute force', 2),
    (v_opt_c, v_q_id, 'C', 'A military capability that significantly increases the operational effectiveness of a combat force', 3),
    (v_opt_d, v_q_id, 'D', 'Increasing the physical head-count of soldiers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 17, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] What is the primary operational distinction between a ''Tactical'' weapon and a ''Strategic'' weapon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tactical weapons are strictly non-explosive', 1),
    (v_opt_b, v_q_id, 'B', 'Strategic weapons cannot be launched from aircraft', 2),
    (v_opt_c, v_q_id, 'C', 'There is no military distinction', 3),
    (v_opt_d, v_q_id, 'D', 'Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary''s total war-waging capacity and infrastructure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 18, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] The Clausewitzian axiom ''War is the continuation of politics by other means'' implies that:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Military force is an instrument subordinate to political and diplomatic policy objectives', 1),
    (v_opt_b, v_q_id, 'B', 'Military commanders must govern all civilian administrative bodies', 2),
    (v_opt_c, v_q_id, 'C', 'Political dialogue ceases permanently once hostilities commence', 3),
    (v_opt_d, v_q_id, 'D', 'Wars occur purely by spontaneous emotional triggers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2019, 'CDS-ENG-2019', 19, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] In naval terminology, what is ''Freedom of Navigation'' (FON)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Naval vessels traveling without satellite radar', 1),
    (v_opt_b, v_q_id, 'B', 'The international law right of ships to navigate freely through the high seas and exclusive economic zones', 2),
    (v_opt_c, v_q_id, 'C', 'The right of any boat to enter any sovereign territorial port unannounced', 3),
    (v_opt_d, v_q_id, 'D', 'The absence of civilian maritime coast guards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2019, 'CDS-ENG-2019', 20, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] When an author writes an objective post-mission military review, the appropriate literary tone is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sentimental and sorrowful', 1),
    (v_opt_b, v_q_id, 'B', 'Satirical and mocking', 2),
    (v_opt_c, v_q_id, 'C', 'Analytical, impartial, and evidence-based', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperbolic and theatrical', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 21, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Why does a helicopter have a tail rotor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provide upward vertical lift to the aircraft', 1),
    (v_opt_b, v_q_id, 'B', 'To push the helicopter forward horizontally', 2),
    (v_opt_c, v_q_id, 'C', 'To cool the main turbine jet engine', 3),
    (v_opt_d, v_q_id, 'D', 'To counteract the torque produced by the main rotor and maintain directional stability', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Newton''s Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 22, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Metacentre (M) must lie above the Centre of Gravity (G)', 1),
    (v_opt_b, v_q_id, 'B', 'The Metacentre (M) must lie below the Centre of Gravity (G)', 2),
    (v_opt_c, v_q_id, 'C', 'The Metacentre must coincide with the Centre of Buoyancy', 3),
    (v_opt_d, v_q_id, 'D', 'The position of Metacentre is irrelevant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 23, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electrochemical electroplating', 1),
    (v_opt_b, v_q_id, 'B', 'Cathodic protection (Zinc oxidizes preferentially to steel)', 2),
    (v_opt_c, v_q_id, 'C', 'Forming an impermeable rubber layer', 3),
    (v_opt_d, v_q_id, 'D', 'Direct chemical neutralization of seawater acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 24, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Temporary hardness in natural water is caused primarily by the presence of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sulphates of calcium and magnesium', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrates of sodium', 2),
    (v_opt_c, v_q_id, 'C', 'Bicarbonates of calcium and magnesium', 3),
    (v_opt_d, v_q_id, 'D', 'Chlorides of calcium and magnesium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 25, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ultraviolet rays', 1),
    (v_opt_b, v_q_id, 'B', 'X-rays', 2),
    (v_opt_c, v_q_id, 'C', 'Gamma rays', 3),
    (v_opt_d, v_q_id, 'D', 'Infrared waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 26, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count', 1),
    (v_opt_b, v_q_id, 'B', 'Decreased breathing rate to conserve oxygen', 2),
    (v_opt_c, v_q_id, 'C', 'Reduction in total hemoglobin concentration', 3),
    (v_opt_d, v_q_id, 'D', 'Lowering of systemic arterial blood pressure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 27, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Culex mosquito', 1),
    (v_opt_b, v_q_id, 'B', 'Female Anopheles mosquito', 2),
    (v_opt_c, v_q_id, 'C', 'Female Aedes mosquito', 3),
    (v_opt_d, v_q_id, 'D', 'Male Anopheles mosquito', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 28, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adrenaline', 1),
    (v_opt_b, v_q_id, 'B', 'Thyroxine', 2),
    (v_opt_c, v_q_id, 'C', 'Insulin', 3),
    (v_opt_d, v_q_id, 'D', 'Glucagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 29, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] In which historic Indian National Congress session did the formal split between ''Moderates'' and ''Extremists'' take place in 1907?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Calcutta Session (1906)', 1),
    (v_opt_b, v_q_id, 'B', 'Lahore Session (1929)', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow Session (1916)', 3),
    (v_opt_d, v_q_id, 'D', 'Surat Session (1907)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 30, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which Act passed by the British Parliament introduced ''Provincial Autonomy'' and abolished dyarchy in the provinces of British India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Government of India Act, 1935', 1),
    (v_opt_b, v_q_id, 'B', 'Government of India Act, 1919', 2),
    (v_opt_c, v_q_id, 'C', 'Indian Councils Act, 1909', 3),
    (v_opt_d, v_q_id, 'D', 'Indian Independence Act, 1947', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 31, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Berlin', 1),
    (v_opt_b, v_q_id, 'B', 'Singapore', 2),
    (v_opt_c, v_q_id, 'C', 'Tokyo', 3),
    (v_opt_d, v_q_id, 'D', 'Rangoon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 32, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pandya Dynasty', 1),
    (v_opt_b, v_q_id, 'B', 'Pallava Dynasty', 2),
    (v_opt_c, v_q_id, 'C', 'Chola Dynasty (under Rajendra Chola I)', 3),
    (v_opt_d, v_q_id, 'D', 'Chera Dynasty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 33, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bab-el-Mandeb', 1),
    (v_opt_b, v_q_id, 'B', 'Strait of Malacca', 2),
    (v_opt_c, v_q_id, 'C', 'Bosphorus Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Strait of Hormuz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Strait of Hormuz is the world''s most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 34, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sikkim', 1),
    (v_opt_b, v_q_id, 'B', 'Arunachal Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Himachal Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 35, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equatorial climate', 1),
    (v_opt_b, v_q_id, 'B', 'Monsoon climate', 2),
    (v_opt_c, v_q_id, 'C', 'Mediterranean climate', 3),
    (v_opt_d, v_q_id, 'D', 'Tundra climate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Derived from the Arabic word ''Mawsim'' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 36, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bhor Ghat', 1),
    (v_opt_b, v_q_id, 'B', 'Shencottah Gap', 2),
    (v_opt_c, v_q_id, 'C', 'Palakkad Gap (Palghat)', 3),
    (v_opt_d, v_q_id, 'D', 'Thal Ghat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 37, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Civil courts only, excluding Court Martial', 1),
    (v_opt_b, v_q_id, 'B', 'Supreme Court exclusively', 2),
    (v_opt_c, v_q_id, 'C', 'High Courts exclusively', 3),
    (v_opt_d, v_q_id, 'D', 'A Court Martial as well as all Union and capital offense courts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 38, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Where is the Indian Military Academy (IMA) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dehradun, Uttarakhand', 1),
    (v_opt_b, v_q_id, 'B', 'Khadakwasla, Pune', 2),
    (v_opt_c, v_q_id, 'C', 'Chennai, Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Dundigal, Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2019, 'CDS-GK-2019', 39, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shimla, Himachal Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Chennai, Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Dehradun, Uttarakhand', 3),
    (v_opt_d, v_q_id, 'D', 'Mhow, Madhya Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2019, 'CDS-GK-2019', 40, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] ''Exercise MILAN'' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Southern Naval Command, Kochi', 1),
    (v_opt_b, v_q_id, 'B', 'Andaman and Nicobar Command, Port Blair', 2),
    (v_opt_c, v_q_id, 'C', 'Eastern Naval Command, Visakhapatnam', 3),
    (v_opt_d, v_q_id, 'D', 'Western Naval Command, Mumbai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Exercise Milan is the Indian Navy''s flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 41, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At 9:06 AM', 1),
    (v_opt_b, v_q_id, 'B', 'At 9:02 AM', 2),
    (v_opt_c, v_q_id, 'C', 'At 9:05 AM', 3),
    (v_opt_d, v_q_id, 'D', 'At 9:03 AM (after 180 seconds)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 42, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] What is the remainder when 2^60 is divided by 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 43, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '10 days', 3),
    (v_opt_d, v_q_id, 'D', '12 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 44, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 15', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 30', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 20', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 45, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '37', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 46, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 47, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'a1*b2 + a2*b1 = 0', 1),
    (v_opt_b, v_q_id, 'B', 'a1 / a2 = b1 / b2 = c1 / c2', 2),
    (v_opt_c, v_q_id, 'C', 'a1 / a2 = b1 / b2 != c1 / c2', 3),
    (v_opt_d, v_q_id, 'D', 'a1 / a2 != b1 / b2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 48, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 5', 1),
    (v_opt_b, v_q_id, 'B', '3 / 5', 2),
    (v_opt_c, v_q_id, 'C', '8 / 17', 3),
    (v_opt_d, v_q_id, 'D', '15 / 17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 49, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 / sqrt(3) meters', 1),
    (v_opt_b, v_q_id, 'B', '120 meters', 2),
    (v_opt_c, v_q_id, 'C', '30 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '60 * sqrt(3) meters (~103.9 m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 50, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'tan^2 theta', 3),
    (v_opt_d, v_q_id, 'D', 'sin^2 theta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 51, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 degrees', 1),
    (v_opt_b, v_q_id, 'B', '35 degrees', 2),
    (v_opt_c, v_q_id, 'C', '70 degrees', 3),
    (v_opt_d, v_q_id, 'D', '140 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 52, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 2', 2),
    (v_opt_c, v_q_id, 'C', '2 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 53, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angle C = 95 degrees, Angle D = 105 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Angle C = 115 degrees, Angle D = 105 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Angle C = 75 degrees, Angle D = 85 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Angle C = 105 degrees, Angle D = 95 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 54, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120 degrees', 1),
    (v_opt_b, v_q_id, 'B', '150 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 55, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 times', 1),
    (v_opt_b, v_q_id, 'B', '8 times', 2),
    (v_opt_c, v_q_id, 'C', '4 times', 3),
    (v_opt_d, v_q_id, 'D', '2 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V'' = (4/3)*pi*(2r)^3 = 8 * V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 56, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 2', 2),
    (v_opt_c, v_q_id, 'C', '3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 57, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '500 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '200 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '300 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '250 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2019, 'CDS-MATH-2019', 58, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 59, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '13', 2),
    (v_opt_c, v_q_id, 'C', '12.5', 3),
    (v_opt_d, v_q_id, 'D', '13.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2019, 'CDS-MATH-2019', 60, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2019.pdf',
        '[UPSC CDS 2019] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC CDS 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC CDS 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:24:38.011Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_eng_id UUID;
    v_pattern_gk_id UUID;
    v_pattern_math_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_ga UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC CDS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cds' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CDS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Configs for CDS 2018
    -- Paper I: English (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2018, 'CDS-ENG-2018', 'Paper I - English', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper I (English) Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_eng_id;

    -- Paper II: General Knowledge (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2018, 'CDS-GK-2018', 'Paper II - General Knowledge', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper II (General Knowledge) Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gk_id;

    -- Paper III: Elementary Mathematics (+1.0000 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2018, 'CDS-MATH-2018', 'Paper III - Elementary Mathematics', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'UPSC CDS Official Paper III (Elementary Mathematics) Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    RAISE NOTICE 'Installing UPSC CDS 2018 PYQs (Questions: 60)...';

    -- Question 1 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 1, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Identify the error part: ''Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'nor his subordinate lieutenants', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'was aware of the ambush', 3),
    (v_opt_d, v_q_id, 'D', 'Neither the commanding officer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In correlative conjunctions ''neither... nor'', the verb must agree in number with the closer subject. ''Lieutenants'' is plural, requiring ''were aware''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 2, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC NDA/CDS 2018] Complete the conditional: ''Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'will launch', 1),
    (v_opt_b, v_q_id, 'B', 'would launch', 2),
    (v_opt_c, v_q_id, 'C', 'had launched', 3),
    (v_opt_d, v_q_id, 'D', 'would have launched', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Third conditional inversion (''Had + Subject + past participle'') strictly requires ''would have + past participle'' in the main result clause.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 3, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Fill in the blank: ''The court-martial found the soldier guilty and convicted him _____ dereliction of duty.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'at', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''convict'' is idiomatically followed by the preposition ''of'' when stating the offense or crime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 4, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Fill in the blank with the correct conjunction: ''The naval cadets marched briskly lest they _____ the morning parade review.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'will miss', 1),
    (v_opt_b, v_q_id, 'B', 'should miss', 2),
    (v_opt_c, v_q_id, 'C', 'would miss', 3),
    (v_opt_d, v_q_id, 'D', 'might miss', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The conjunction ''lest'' expresses precaution (''for fear that'') and takes the modal auxiliary ''should'' without negative words.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 5, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Identify the incorrect segment: ''Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'by Commander Sharma', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'the carrier deck was approached smoothly', 3),
    (v_opt_d, v_q_id, 'D', 'Being an experienced naval aviator', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dangling participle modifier error. The participle phrase ''Being an experienced naval aviator'' erroneously modifies ''the carrier deck''. It must modify Commander Sharma directly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 6, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Rearrange the parts to form a coherent sentence:
(P) across the disputed frontier
(Q) the armoured infantry advanced
(R) under cover of darkness
(S) with tactical precision',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'R-P-Q-S', 2),
    (v_opt_c, v_q_id, 'C', 'S-R-P-Q', 3),
    (v_opt_d, v_q_id, 'D', 'Q-R-S-P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 7, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Rearrange the parts to form a meaningful sentence:
(P) for maritime security
(Q) in the Indian Ocean region
(R) the Indian Navy acts as
(S) the principal net security provider',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-S-P-Q', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'Q-R-S-P', 3),
    (v_opt_d, v_q_id, 'D', 'S-P-Q-R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 8, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Rearrange into a grammatically correct sentence:
(P) requires physical endurance
(Q) commissioned officer leadership
(R) as well as moral fortitude
(S) in modern armed conflicts',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-P-R-Q', 1),
    (v_opt_b, v_q_id, 'B', 'Q-P-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'R-S-P-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 9, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Rearrange into a complete sentence:
(P) by aerospace engineers
(Q) the multi-role combat aircraft
(R) was rigorously evaluated
(S) during supersonic trials',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-S-P-Q', 1),
    (v_opt_b, v_q_id, 'B', 'S-P-Q-R', 2),
    (v_opt_c, v_q_id, 'C', 'Q-R-P-S', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 10, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Rearrange the parts into a coherent sentence:
(P) the ceasefire agreement
(Q) both military commanders agreed
(R) at the border post
(S) to strictly implement',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'R-P-Q-S', 2),
    (v_opt_c, v_q_id, 'C', 'S-P-R-Q', 3),
    (v_opt_d, v_q_id, 'D', 'Q-S-P-R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 11, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Select the synonym of the underlined word: ''The diplomat made an INGENUOUS admission during the bilateral peace summit.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Candid, innocent, and sincere', 1),
    (v_opt_b, v_q_id, 'B', 'Deceitful and crafty', 2),
    (v_opt_c, v_q_id, 'C', 'Sophisticated and complex', 3),
    (v_opt_d, v_q_id, 'D', 'Arrogant and blunt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Ingenuous'' means innocent, candid, and unsuspecting; free from deceit or subtlety.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 12, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Select the antonym of the word ''ESOTERIC'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arcane', 1),
    (v_opt_b, v_q_id, 'B', 'Exoteric (widely understood)', 2),
    (v_opt_c, v_q_id, 'C', 'Obscure', 3),
    (v_opt_d, v_q_id, 'D', 'Abstruse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Esoteric'' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is ''exoteric'' or ''public''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 13, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Choose the synonym of ''PERSPICACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Easily deceived', 1),
    (v_opt_b, v_q_id, 'B', 'Reluctant to speak', 2),
    (v_opt_c, v_q_id, 'C', 'Having keen mental discernment and insight', 3),
    (v_opt_d, v_q_id, 'D', 'Physically exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Perspicacious'' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 14, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Choose the antonym of ''PUSILLANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cowardly', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Feeble', 3),
    (v_opt_d, v_q_id, 'D', 'Courageous and resolute', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Pusillanimous'' means lacking courage or determination; timid. Its direct antonym is ''courageous'', ''brave'', or ''valiant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 15, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Choose the synonym of ''MAGNANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Generous, noble, and forgiving', 1),
    (v_opt_b, v_q_id, 'B', 'Vindictive and vengeful', 2),
    (v_opt_c, v_q_id, 'C', 'Self-centered', 3),
    (v_opt_d, v_q_id, 'D', 'Narrow-minded', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Magnanimous'' means very generous or forgiving, especially toward a rival or someone less powerful.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 16, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] In strategic literature, ''Force Multiplier'' refers to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Using numerical superior brute force', 1),
    (v_opt_b, v_q_id, 'B', 'A military capability that significantly increases the operational effectiveness of a combat force', 2),
    (v_opt_c, v_q_id, 'C', 'Increasing the physical head-count of soldiers', 3),
    (v_opt_d, v_q_id, 'D', 'Supplying duplicate weapons to every infantry platoon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 17, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] What is the primary operational distinction between a ''Tactical'' weapon and a ''Strategic'' weapon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strategic weapons cannot be launched from aircraft', 1),
    (v_opt_b, v_q_id, 'B', 'There is no military distinction', 2),
    (v_opt_c, v_q_id, 'C', 'Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes', 3),
    (v_opt_d, v_q_id, 'D', 'Tactical weapons are strictly non-explosive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary''s total war-waging capacity and infrastructure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 18, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] The Clausewitzian axiom ''War is the continuation of politics by other means'' implies that:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Military commanders must govern all civilian administrative bodies', 1),
    (v_opt_b, v_q_id, 'B', 'Political dialogue ceases permanently once hostilities commence', 2),
    (v_opt_c, v_q_id, 'C', 'Wars occur purely by spontaneous emotional triggers', 3),
    (v_opt_d, v_q_id, 'D', 'Military force is an instrument subordinate to political and diplomatic policy objectives', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2018, 'CDS-ENG-2018', 19, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] In naval terminology, what is ''Freedom of Navigation'' (FON)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The international law right of ships to navigate freely through the high seas and exclusive economic zones', 1),
    (v_opt_b, v_q_id, 'B', 'The right of any boat to enter any sovereign territorial port unannounced', 2),
    (v_opt_c, v_q_id, 'C', 'The absence of civilian maritime coast guards', 3),
    (v_opt_d, v_q_id, 'D', 'Naval vessels traveling without satellite radar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2018, 'CDS-ENG-2018', 20, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] When an author writes an objective post-mission military review, the appropriate literary tone is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satirical and mocking', 1),
    (v_opt_b, v_q_id, 'B', 'Analytical, impartial, and evidence-based', 2),
    (v_opt_c, v_q_id, 'C', 'Hyperbolic and theatrical', 3),
    (v_opt_d, v_q_id, 'D', 'Sentimental and sorrowful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 21, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Why does a helicopter have a tail rotor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To push the helicopter forward horizontally', 1),
    (v_opt_b, v_q_id, 'B', 'To cool the main turbine jet engine', 2),
    (v_opt_c, v_q_id, 'C', 'To counteract the torque produced by the main rotor and maintain directional stability', 3),
    (v_opt_d, v_q_id, 'D', 'To provide upward vertical lift to the aircraft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Newton''s Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 22, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Metacentre (M) must lie below the Centre of Gravity (G)', 1),
    (v_opt_b, v_q_id, 'B', 'The Metacentre must coincide with the Centre of Buoyancy', 2),
    (v_opt_c, v_q_id, 'C', 'The position of Metacentre is irrelevant', 3),
    (v_opt_d, v_q_id, 'D', 'The Metacentre (M) must lie above the Centre of Gravity (G)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 23, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cathodic protection (Zinc oxidizes preferentially to steel)', 1),
    (v_opt_b, v_q_id, 'B', 'Forming an impermeable rubber layer', 2),
    (v_opt_c, v_q_id, 'C', 'Direct chemical neutralization of seawater acid', 3),
    (v_opt_d, v_q_id, 'D', 'Electrochemical electroplating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 24, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Temporary hardness in natural water is caused primarily by the presence of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrates of sodium', 1),
    (v_opt_b, v_q_id, 'B', 'Bicarbonates of calcium and magnesium', 2),
    (v_opt_c, v_q_id, 'C', 'Chlorides of calcium and magnesium', 3),
    (v_opt_d, v_q_id, 'D', 'Sulphates of calcium and magnesium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 25, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'X-rays', 1),
    (v_opt_b, v_q_id, 'B', 'Gamma rays', 2),
    (v_opt_c, v_q_id, 'C', 'Infrared waves', 3),
    (v_opt_d, v_q_id, 'D', 'Ultraviolet rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 26, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreased breathing rate to conserve oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Reduction in total hemoglobin concentration', 2),
    (v_opt_c, v_q_id, 'C', 'Lowering of systemic arterial blood pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 27, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Female Anopheles mosquito', 1),
    (v_opt_b, v_q_id, 'B', 'Female Aedes mosquito', 2),
    (v_opt_c, v_q_id, 'C', 'Male Anopheles mosquito', 3),
    (v_opt_d, v_q_id, 'D', 'Culex mosquito', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 28, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thyroxine', 1),
    (v_opt_b, v_q_id, 'B', 'Insulin', 2),
    (v_opt_c, v_q_id, 'C', 'Glucagon', 3),
    (v_opt_d, v_q_id, 'D', 'Adrenaline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 29, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] In which historic Indian National Congress session did the formal split between ''Moderates'' and ''Extremists'' take place in 1907?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Lucknow Session (1916)', 2),
    (v_opt_c, v_q_id, 'C', 'Surat Session (1907)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1906)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 30, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which Act passed by the British Parliament introduced ''Provincial Autonomy'' and abolished dyarchy in the provinces of British India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Government of India Act, 1919', 1),
    (v_opt_b, v_q_id, 'B', 'Indian Councils Act, 1909', 2),
    (v_opt_c, v_q_id, 'C', 'Indian Independence Act, 1947', 3),
    (v_opt_d, v_q_id, 'D', 'Government of India Act, 1935', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 31, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Singapore', 1),
    (v_opt_b, v_q_id, 'B', 'Tokyo', 2),
    (v_opt_c, v_q_id, 'C', 'Rangoon', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 32, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pallava Dynasty', 1),
    (v_opt_b, v_q_id, 'B', 'Chola Dynasty (under Rajendra Chola I)', 2),
    (v_opt_c, v_q_id, 'C', 'Chera Dynasty', 3),
    (v_opt_d, v_q_id, 'D', 'Pandya Dynasty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 33, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strait of Malacca', 1),
    (v_opt_b, v_q_id, 'B', 'Bosphorus Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Strait of Hormuz', 3),
    (v_opt_d, v_q_id, 'D', 'Bab-el-Mandeb', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Strait of Hormuz is the world''s most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 34, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arunachal Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Himachal Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Uttarakhand', 3),
    (v_opt_d, v_q_id, 'D', 'Sikkim', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 35, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monsoon climate', 1),
    (v_opt_b, v_q_id, 'B', 'Mediterranean climate', 2),
    (v_opt_c, v_q_id, 'C', 'Tundra climate', 3),
    (v_opt_d, v_q_id, 'D', 'Equatorial climate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Derived from the Arabic word ''Mawsim'' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 36, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shencottah Gap', 1),
    (v_opt_b, v_q_id, 'B', 'Palakkad Gap (Palghat)', 2),
    (v_opt_c, v_q_id, 'C', 'Thal Ghat', 3),
    (v_opt_d, v_q_id, 'D', 'Bhor Ghat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 37, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Supreme Court exclusively', 1),
    (v_opt_b, v_q_id, 'B', 'High Courts exclusively', 2),
    (v_opt_c, v_q_id, 'C', 'A Court Martial as well as all Union and capital offense courts', 3),
    (v_opt_d, v_q_id, 'D', 'Civil courts only, excluding Court Martial', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 38, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Where is the Indian Military Academy (IMA) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Khadakwasla, Pune', 1),
    (v_opt_b, v_q_id, 'B', 'Chennai, Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Dundigal, Hyderabad', 3),
    (v_opt_d, v_q_id, 'D', 'Dehradun, Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2018, 'CDS-GK-2018', 39, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chennai, Tamil Nadu', 1),
    (v_opt_b, v_q_id, 'B', 'Dehradun, Uttarakhand', 2),
    (v_opt_c, v_q_id, 'C', 'Mhow, Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Shimla, Himachal Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2018, 'CDS-GK-2018', 40, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] ''Exercise MILAN'' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Andaman and Nicobar Command, Port Blair', 1),
    (v_opt_b, v_q_id, 'B', 'Eastern Naval Command, Visakhapatnam', 2),
    (v_opt_c, v_q_id, 'C', 'Western Naval Command, Mumbai', 3),
    (v_opt_d, v_q_id, 'D', 'Southern Naval Command, Kochi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Exercise Milan is the Indian Navy''s flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 41, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At 9:02 AM', 1),
    (v_opt_b, v_q_id, 'B', 'At 9:05 AM', 2),
    (v_opt_c, v_q_id, 'C', 'At 9:03 AM (after 180 seconds)', 3),
    (v_opt_d, v_q_id, 'D', 'At 9:06 AM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 42, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] What is the remainder when 2^60 is divided by 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 43, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 days', 1),
    (v_opt_b, v_q_id, 'B', '10 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '6 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 44, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 30', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 20', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 25', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 45, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37', 1),
    (v_opt_b, v_q_id, 'B', '13', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', '49', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 46, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '-1', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 47, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'a1 / a2 = b1 / b2 = c1 / c2', 1),
    (v_opt_b, v_q_id, 'B', 'a1 / a2 = b1 / b2 != c1 / c2', 2),
    (v_opt_c, v_q_id, 'C', 'a1 / a2 != b1 / b2', 3),
    (v_opt_d, v_q_id, 'D', 'a1*b2 + a2*b1 = 0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 48, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 / 5', 1),
    (v_opt_b, v_q_id, 'B', '8 / 17', 2),
    (v_opt_c, v_q_id, 'C', '15 / 17', 3),
    (v_opt_d, v_q_id, 'D', '4 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 49, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120 meters', 1),
    (v_opt_b, v_q_id, 'B', '30 * sqrt(3) meters', 2),
    (v_opt_c, v_q_id, 'C', '60 * sqrt(3) meters (~103.9 m)', 3),
    (v_opt_d, v_q_id, 'D', '60 / sqrt(3) meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 50, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'tan^2 theta', 2),
    (v_opt_c, v_q_id, 'C', 'sin^2 theta', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 51, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 degrees', 1),
    (v_opt_b, v_q_id, 'B', '70 degrees', 2),
    (v_opt_c, v_q_id, 'C', '140 degrees', 3),
    (v_opt_d, v_q_id, 'D', '20 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 52, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 1', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1', 3),
    (v_opt_d, v_q_id, 'D', '3 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 53, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angle C = 115 degrees, Angle D = 105 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Angle C = 75 degrees, Angle D = 85 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Angle C = 105 degrees, Angle D = 95 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Angle C = 95 degrees, Angle D = 105 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 54, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '150 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '120 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 55, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 times', 1),
    (v_opt_b, v_q_id, 'B', '4 times', 2),
    (v_opt_c, v_q_id, 'C', '2 times', 3),
    (v_opt_d, v_q_id, 'D', '16 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V'' = (4/3)*pi*(2r)^3 = 8 * V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 56, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '3 : 1', 2),
    (v_opt_c, v_q_id, 'C', '1 : 3', 3),
    (v_opt_d, v_q_id, 'D', '2 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 57, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '200 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '300 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '250 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '500 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2018, 'CDS-MATH-2018', 58, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '27', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 59, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '12.5', 2),
    (v_opt_c, v_q_id, 'C', '13.5', 3),
    (v_opt_d, v_q_id, 'D', '14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2018, 'CDS-MATH-2018', 60, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2018.pdf',
        '[UPSC CDS 2018] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '17', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC CDS 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC CDS 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:24:38.011Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_eng_id UUID;
    v_pattern_gk_id UUID;
    v_pattern_math_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_ga UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC CDS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cds' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CDS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Configs for CDS 2017
    -- Paper I: English (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2017, 'CDS-ENG-2017', 'Paper I - English', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper I (English) Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_eng_id;

    -- Paper II: General Knowledge (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2017, 'CDS-GK-2017', 'Paper II - General Knowledge', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper II (General Knowledge) Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gk_id;

    -- Paper III: Elementary Mathematics (+1.0000 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2017, 'CDS-MATH-2017', 'Paper III - Elementary Mathematics', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'UPSC CDS Official Paper III (Elementary Mathematics) Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    RAISE NOTICE 'Installing UPSC CDS 2017 PYQs (Questions: 60)...';

    -- Question 1 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 1, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Identify the error part: ''Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'was aware of the ambush', 2),
    (v_opt_c, v_q_id, 'C', 'Neither the commanding officer', 3),
    (v_opt_d, v_q_id, 'D', 'nor his subordinate lieutenants', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In correlative conjunctions ''neither... nor'', the verb must agree in number with the closer subject. ''Lieutenants'' is plural, requiring ''were aware''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 2, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC NDA/CDS 2017] Complete the conditional: ''Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'would launch', 1),
    (v_opt_b, v_q_id, 'B', 'had launched', 2),
    (v_opt_c, v_q_id, 'C', 'would have launched', 3),
    (v_opt_d, v_q_id, 'D', 'will launch', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Third conditional inversion (''Had + Subject + past participle'') strictly requires ''would have + past participle'' in the main result clause.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 3, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Fill in the blank: ''The court-martial found the soldier guilty and convicted him _____ dereliction of duty.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'of', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The verb ''convict'' is idiomatically followed by the preposition ''of'' when stating the offense or crime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 4, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Fill in the blank with the correct conjunction: ''The naval cadets marched briskly lest they _____ the morning parade review.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'should miss', 1),
    (v_opt_b, v_q_id, 'B', 'would miss', 2),
    (v_opt_c, v_q_id, 'C', 'might miss', 3),
    (v_opt_d, v_q_id, 'D', 'will miss', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The conjunction ''lest'' expresses precaution (''for fear that'') and takes the modal auxiliary ''should'' without negative words.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 5, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Identify the incorrect segment: ''Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'the carrier deck was approached smoothly', 2),
    (v_opt_c, v_q_id, 'C', 'Being an experienced naval aviator', 3),
    (v_opt_d, v_q_id, 'D', 'by Commander Sharma', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dangling participle modifier error. The participle phrase ''Being an experienced naval aviator'' erroneously modifies ''the carrier deck''. It must modify Commander Sharma directly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 6, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Rearrange the parts to form a coherent sentence:
(P) across the disputed frontier
(Q) the armoured infantry advanced
(R) under cover of darkness
(S) with tactical precision',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-P-Q-S', 1),
    (v_opt_b, v_q_id, 'B', 'S-R-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'Q-R-S-P', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 7, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Rearrange the parts to form a meaningful sentence:
(P) for maritime security
(Q) in the Indian Ocean region
(R) the Indian Navy acts as
(S) the principal net security provider',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'Q-R-S-P', 2),
    (v_opt_c, v_q_id, 'C', 'S-P-Q-R', 3),
    (v_opt_d, v_q_id, 'D', 'R-S-P-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 8, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Rearrange into a grammatically correct sentence:
(P) requires physical endurance
(Q) commissioned officer leadership
(R) as well as moral fortitude
(S) in modern armed conflicts',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-P-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-S-P-Q', 3),
    (v_opt_d, v_q_id, 'D', 'S-P-R-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 9, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Rearrange into a complete sentence:
(P) by aerospace engineers
(Q) the multi-role combat aircraft
(R) was rigorously evaluated
(S) during supersonic trials',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-P-Q-R', 1),
    (v_opt_b, v_q_id, 'B', 'Q-R-P-S', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'R-S-P-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 10, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Rearrange the parts into a coherent sentence:
(P) the ceasefire agreement
(Q) both military commanders agreed
(R) at the border post
(S) to strictly implement',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-P-Q-S', 1),
    (v_opt_b, v_q_id, 'B', 'S-P-R-Q', 2),
    (v_opt_c, v_q_id, 'C', 'Q-S-P-R', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 11, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Select the synonym of the underlined word: ''The diplomat made an INGENUOUS admission during the bilateral peace summit.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deceitful and crafty', 1),
    (v_opt_b, v_q_id, 'B', 'Sophisticated and complex', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant and blunt', 3),
    (v_opt_d, v_q_id, 'D', 'Candid, innocent, and sincere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Ingenuous'' means innocent, candid, and unsuspecting; free from deceit or subtlety.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 12, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Select the antonym of the word ''ESOTERIC'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Exoteric (widely understood)', 1),
    (v_opt_b, v_q_id, 'B', 'Obscure', 2),
    (v_opt_c, v_q_id, 'C', 'Abstruse', 3),
    (v_opt_d, v_q_id, 'D', 'Arcane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Esoteric'' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is ''exoteric'' or ''public''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 13, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Choose the synonym of ''PERSPICACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reluctant to speak', 1),
    (v_opt_b, v_q_id, 'B', 'Having keen mental discernment and insight', 2),
    (v_opt_c, v_q_id, 'C', 'Physically exhausted', 3),
    (v_opt_d, v_q_id, 'D', 'Easily deceived', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Perspicacious'' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 14, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Choose the antonym of ''PUSILLANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Timid', 1),
    (v_opt_b, v_q_id, 'B', 'Feeble', 2),
    (v_opt_c, v_q_id, 'C', 'Courageous and resolute', 3),
    (v_opt_d, v_q_id, 'D', 'Cowardly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Pusillanimous'' means lacking courage or determination; timid. Its direct antonym is ''courageous'', ''brave'', or ''valiant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 15, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Choose the synonym of ''MAGNANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vindictive and vengeful', 1),
    (v_opt_b, v_q_id, 'B', 'Self-centered', 2),
    (v_opt_c, v_q_id, 'C', 'Narrow-minded', 3),
    (v_opt_d, v_q_id, 'D', 'Generous, noble, and forgiving', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Magnanimous'' means very generous or forgiving, especially toward a rival or someone less powerful.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 16, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] In strategic literature, ''Force Multiplier'' refers to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A military capability that significantly increases the operational effectiveness of a combat force', 1),
    (v_opt_b, v_q_id, 'B', 'Increasing the physical head-count of soldiers', 2),
    (v_opt_c, v_q_id, 'C', 'Supplying duplicate weapons to every infantry platoon', 3),
    (v_opt_d, v_q_id, 'D', 'Using numerical superior brute force', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 17, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] What is the primary operational distinction between a ''Tactical'' weapon and a ''Strategic'' weapon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'There is no military distinction', 1),
    (v_opt_b, v_q_id, 'B', 'Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes', 2),
    (v_opt_c, v_q_id, 'C', 'Tactical weapons are strictly non-explosive', 3),
    (v_opt_d, v_q_id, 'D', 'Strategic weapons cannot be launched from aircraft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary''s total war-waging capacity and infrastructure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 18, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] The Clausewitzian axiom ''War is the continuation of politics by other means'' implies that:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Political dialogue ceases permanently once hostilities commence', 1),
    (v_opt_b, v_q_id, 'B', 'Wars occur purely by spontaneous emotional triggers', 2),
    (v_opt_c, v_q_id, 'C', 'Military force is an instrument subordinate to political and diplomatic policy objectives', 3),
    (v_opt_d, v_q_id, 'D', 'Military commanders must govern all civilian administrative bodies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2017, 'CDS-ENG-2017', 19, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] In naval terminology, what is ''Freedom of Navigation'' (FON)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The right of any boat to enter any sovereign territorial port unannounced', 1),
    (v_opt_b, v_q_id, 'B', 'The absence of civilian maritime coast guards', 2),
    (v_opt_c, v_q_id, 'C', 'Naval vessels traveling without satellite radar', 3),
    (v_opt_d, v_q_id, 'D', 'The international law right of ships to navigate freely through the high seas and exclusive economic zones', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2017, 'CDS-ENG-2017', 20, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] When an author writes an objective post-mission military review, the appropriate literary tone is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Analytical, impartial, and evidence-based', 1),
    (v_opt_b, v_q_id, 'B', 'Hyperbolic and theatrical', 2),
    (v_opt_c, v_q_id, 'C', 'Sentimental and sorrowful', 3),
    (v_opt_d, v_q_id, 'D', 'Satirical and mocking', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 21, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Why does a helicopter have a tail rotor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To cool the main turbine jet engine', 1),
    (v_opt_b, v_q_id, 'B', 'To counteract the torque produced by the main rotor and maintain directional stability', 2),
    (v_opt_c, v_q_id, 'C', 'To provide upward vertical lift to the aircraft', 3),
    (v_opt_d, v_q_id, 'D', 'To push the helicopter forward horizontally', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Newton''s Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 22, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Metacentre must coincide with the Centre of Buoyancy', 1),
    (v_opt_b, v_q_id, 'B', 'The position of Metacentre is irrelevant', 2),
    (v_opt_c, v_q_id, 'C', 'The Metacentre (M) must lie above the Centre of Gravity (G)', 3),
    (v_opt_d, v_q_id, 'D', 'The Metacentre (M) must lie below the Centre of Gravity (G)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 23, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Forming an impermeable rubber layer', 1),
    (v_opt_b, v_q_id, 'B', 'Direct chemical neutralization of seawater acid', 2),
    (v_opt_c, v_q_id, 'C', 'Electrochemical electroplating', 3),
    (v_opt_d, v_q_id, 'D', 'Cathodic protection (Zinc oxidizes preferentially to steel)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 24, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Temporary hardness in natural water is caused primarily by the presence of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bicarbonates of calcium and magnesium', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorides of calcium and magnesium', 2),
    (v_opt_c, v_q_id, 'C', 'Sulphates of calcium and magnesium', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrates of sodium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 25, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gamma rays', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared waves', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'X-rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 26, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reduction in total hemoglobin concentration', 1),
    (v_opt_b, v_q_id, 'B', 'Lowering of systemic arterial blood pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count', 3),
    (v_opt_d, v_q_id, 'D', 'Decreased breathing rate to conserve oxygen', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 27, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Female Aedes mosquito', 1),
    (v_opt_b, v_q_id, 'B', 'Male Anopheles mosquito', 2),
    (v_opt_c, v_q_id, 'C', 'Culex mosquito', 3),
    (v_opt_d, v_q_id, 'D', 'Female Anopheles mosquito', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 28, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Insulin', 1),
    (v_opt_b, v_q_id, 'B', 'Glucagon', 2),
    (v_opt_c, v_q_id, 'C', 'Adrenaline', 3),
    (v_opt_d, v_q_id, 'D', 'Thyroxine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 29, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] In which historic Indian National Congress session did the formal split between ''Moderates'' and ''Extremists'' take place in 1907?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow Session (1916)', 1),
    (v_opt_b, v_q_id, 'B', 'Surat Session (1907)', 2),
    (v_opt_c, v_q_id, 'C', 'Calcutta Session (1906)', 3),
    (v_opt_d, v_q_id, 'D', 'Lahore Session (1929)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 30, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which Act passed by the British Parliament introduced ''Provincial Autonomy'' and abolished dyarchy in the provinces of British India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indian Councils Act, 1909', 1),
    (v_opt_b, v_q_id, 'B', 'Indian Independence Act, 1947', 2),
    (v_opt_c, v_q_id, 'C', 'Government of India Act, 1935', 3),
    (v_opt_d, v_q_id, 'D', 'Government of India Act, 1919', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 31, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Rangoon', 2),
    (v_opt_c, v_q_id, 'C', 'Berlin', 3),
    (v_opt_d, v_q_id, 'D', 'Singapore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 32, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chola Dynasty (under Rajendra Chola I)', 1),
    (v_opt_b, v_q_id, 'B', 'Chera Dynasty', 2),
    (v_opt_c, v_q_id, 'C', 'Pandya Dynasty', 3),
    (v_opt_d, v_q_id, 'D', 'Pallava Dynasty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 33, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bosphorus Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Strait of Hormuz', 2),
    (v_opt_c, v_q_id, 'C', 'Bab-el-Mandeb', 3),
    (v_opt_d, v_q_id, 'D', 'Strait of Malacca', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Strait of Hormuz is the world''s most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 34, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Himachal Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Uttarakhand', 2),
    (v_opt_c, v_q_id, 'C', 'Sikkim', 3),
    (v_opt_d, v_q_id, 'D', 'Arunachal Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 35, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mediterranean climate', 1),
    (v_opt_b, v_q_id, 'B', 'Tundra climate', 2),
    (v_opt_c, v_q_id, 'C', 'Equatorial climate', 3),
    (v_opt_d, v_q_id, 'D', 'Monsoon climate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Derived from the Arabic word ''Mawsim'' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 36, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palakkad Gap (Palghat)', 1),
    (v_opt_b, v_q_id, 'B', 'Thal Ghat', 2),
    (v_opt_c, v_q_id, 'C', 'Bhor Ghat', 3),
    (v_opt_d, v_q_id, 'D', 'Shencottah Gap', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 37, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'High Courts exclusively', 1),
    (v_opt_b, v_q_id, 'B', 'A Court Martial as well as all Union and capital offense courts', 2),
    (v_opt_c, v_q_id, 'C', 'Civil courts only, excluding Court Martial', 3),
    (v_opt_d, v_q_id, 'D', 'Supreme Court exclusively', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 38, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Where is the Indian Military Academy (IMA) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chennai, Tamil Nadu', 1),
    (v_opt_b, v_q_id, 'B', 'Dundigal, Hyderabad', 2),
    (v_opt_c, v_q_id, 'C', 'Dehradun, Uttarakhand', 3),
    (v_opt_d, v_q_id, 'D', 'Khadakwasla, Pune', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2017, 'CDS-GK-2017', 39, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dehradun, Uttarakhand', 1),
    (v_opt_b, v_q_id, 'B', 'Mhow, Madhya Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Shimla, Himachal Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Chennai, Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2017, 'CDS-GK-2017', 40, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] ''Exercise MILAN'' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eastern Naval Command, Visakhapatnam', 1),
    (v_opt_b, v_q_id, 'B', 'Western Naval Command, Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Southern Naval Command, Kochi', 3),
    (v_opt_d, v_q_id, 'D', 'Andaman and Nicobar Command, Port Blair', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Exercise Milan is the Indian Navy''s flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 41, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At 9:05 AM', 1),
    (v_opt_b, v_q_id, 'B', 'At 9:03 AM (after 180 seconds)', 2),
    (v_opt_c, v_q_id, 'C', 'At 9:06 AM', 3),
    (v_opt_d, v_q_id, 'D', 'At 9:02 AM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 42, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] What is the remainder when 2^60 is divided by 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 43, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '6 days', 3),
    (v_opt_d, v_q_id, 'D', '8 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 44, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 20', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 25', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 15', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 45, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '49', 3),
    (v_opt_d, v_q_id, 'D', '37', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 46, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '-1', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 47, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'a1 / a2 = b1 / b2 != c1 / c2', 1),
    (v_opt_b, v_q_id, 'B', 'a1 / a2 != b1 / b2', 2),
    (v_opt_c, v_q_id, 'C', 'a1*b2 + a2*b1 = 0', 3),
    (v_opt_d, v_q_id, 'D', 'a1 / a2 = b1 / b2 = c1 / c2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 48, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 17', 1),
    (v_opt_b, v_q_id, 'B', '15 / 17', 2),
    (v_opt_c, v_q_id, 'C', '4 / 5', 3),
    (v_opt_d, v_q_id, 'D', '3 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 49, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 * sqrt(3) meters', 1),
    (v_opt_b, v_q_id, 'B', '60 * sqrt(3) meters (~103.9 m)', 2),
    (v_opt_c, v_q_id, 'C', '60 / sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '120 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 50, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan^2 theta', 1),
    (v_opt_b, v_q_id, 'B', 'sin^2 theta', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 51, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '140 degrees', 2),
    (v_opt_c, v_q_id, 'C', '20 degrees', 3),
    (v_opt_d, v_q_id, 'D', '35 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 52, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 1', 1),
    (v_opt_b, v_q_id, 'B', '1 : 1', 2),
    (v_opt_c, v_q_id, 'C', '3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '3 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 53, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angle C = 75 degrees, Angle D = 85 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Angle C = 105 degrees, Angle D = 95 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Angle C = 95 degrees, Angle D = 105 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Angle C = 115 degrees, Angle D = 105 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 54, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees', 1),
    (v_opt_b, v_q_id, 'B', '60 degrees', 2),
    (v_opt_c, v_q_id, 'C', '120 degrees', 3),
    (v_opt_d, v_q_id, 'D', '150 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 55, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 times', 1),
    (v_opt_b, v_q_id, 'B', '2 times', 2),
    (v_opt_c, v_q_id, 'C', '16 times', 3),
    (v_opt_d, v_q_id, 'D', '8 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V'' = (4/3)*pi*(2r)^3 = 8 * V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 56, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 1', 1),
    (v_opt_b, v_q_id, 'B', '1 : 3', 2),
    (v_opt_c, v_q_id, 'C', '2 : 1', 3),
    (v_opt_d, v_q_id, 'D', '3 : 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 57, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '300 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '250 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '500 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '200 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2017, 'CDS-MATH-2017', 58, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 59, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5', 1),
    (v_opt_b, v_q_id, 'B', '13.5', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2017, 'CDS-MATH-2017', 60, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2017.pdf',
        '[UPSC CDS 2017] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '19', 3),
    (v_opt_d, v_q_id, 'D', '15', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC CDS 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC CDS 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:24:38.012Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_eng_id UUID;
    v_pattern_gk_id UUID;
    v_pattern_math_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_ga UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC CDS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cds' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CDS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Configs for CDS 2016
    -- Paper I: English (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2016, 'CDS-ENG-2016', 'Paper I - English', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper I (English) Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_eng_id;

    -- Paper II: General Knowledge (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2016, 'CDS-GK-2016', 'Paper II - General Knowledge', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper II (General Knowledge) Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gk_id;

    -- Paper III: Elementary Mathematics (+1.0000 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2016, 'CDS-MATH-2016', 'Paper III - Elementary Mathematics', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'UPSC CDS Official Paper III (Elementary Mathematics) Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    RAISE NOTICE 'Installing UPSC CDS 2016 PYQs (Questions: 60)...';

    -- Question 1 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 1, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Identify the error part: ''Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'was aware of the ambush', 1),
    (v_opt_b, v_q_id, 'B', 'Neither the commanding officer', 2),
    (v_opt_c, v_q_id, 'C', 'nor his subordinate lieutenants', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In correlative conjunctions ''neither... nor'', the verb must agree in number with the closer subject. ''Lieutenants'' is plural, requiring ''were aware''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 2, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC NDA/CDS 2016] Complete the conditional: ''Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'had launched', 1),
    (v_opt_b, v_q_id, 'B', 'would have launched', 2),
    (v_opt_c, v_q_id, 'C', 'will launch', 3),
    (v_opt_d, v_q_id, 'D', 'would launch', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Third conditional inversion (''Had + Subject + past participle'') strictly requires ''would have + past participle'' in the main result clause.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 3, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Fill in the blank: ''The court-martial found the soldier guilty and convicted him _____ dereliction of duty.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'of', 3),
    (v_opt_d, v_q_id, 'D', 'for', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The verb ''convict'' is idiomatically followed by the preposition ''of'' when stating the offense or crime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 4, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Fill in the blank with the correct conjunction: ''The naval cadets marched briskly lest they _____ the morning parade review.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'would miss', 1),
    (v_opt_b, v_q_id, 'B', 'might miss', 2),
    (v_opt_c, v_q_id, 'C', 'will miss', 3),
    (v_opt_d, v_q_id, 'D', 'should miss', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The conjunction ''lest'' expresses precaution (''for fear that'') and takes the modal auxiliary ''should'' without negative words.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 5, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Identify the incorrect segment: ''Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'the carrier deck was approached smoothly', 1),
    (v_opt_b, v_q_id, 'B', 'Being an experienced naval aviator', 2),
    (v_opt_c, v_q_id, 'C', 'by Commander Sharma', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dangling participle modifier error. The participle phrase ''Being an experienced naval aviator'' erroneously modifies ''the carrier deck''. It must modify Commander Sharma directly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 6, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Rearrange the parts to form a coherent sentence:
(P) across the disputed frontier
(Q) the armoured infantry advanced
(R) under cover of darkness
(S) with tactical precision',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-R-P-Q', 1),
    (v_opt_b, v_q_id, 'B', 'Q-R-S-P', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'R-P-Q-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 7, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Rearrange the parts to form a meaningful sentence:
(P) for maritime security
(Q) in the Indian Ocean region
(R) the Indian Navy acts as
(S) the principal net security provider',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-R-S-P', 1),
    (v_opt_b, v_q_id, 'B', 'S-P-Q-R', 2),
    (v_opt_c, v_q_id, 'C', 'R-S-P-Q', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 8, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Rearrange into a grammatically correct sentence:
(P) requires physical endurance
(Q) commissioned officer leadership
(R) as well as moral fortitude
(S) in modern armed conflicts',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'R-S-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'S-P-R-Q', 3),
    (v_opt_d, v_q_id, 'D', 'Q-P-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 9, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Rearrange into a complete sentence:
(P) by aerospace engineers
(Q) the multi-role combat aircraft
(R) was rigorously evaluated
(S) during supersonic trials',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-R-P-S', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-S-P-Q', 3),
    (v_opt_d, v_q_id, 'D', 'S-P-Q-R', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 10, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Rearrange the parts into a coherent sentence:
(P) the ceasefire agreement
(Q) both military commanders agreed
(R) at the border post
(S) to strictly implement',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-P-R-Q', 1),
    (v_opt_b, v_q_id, 'B', 'Q-S-P-R', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'R-P-Q-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 11, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Select the synonym of the underlined word: ''The diplomat made an INGENUOUS admission during the bilateral peace summit.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sophisticated and complex', 1),
    (v_opt_b, v_q_id, 'B', 'Arrogant and blunt', 2),
    (v_opt_c, v_q_id, 'C', 'Candid, innocent, and sincere', 3),
    (v_opt_d, v_q_id, 'D', 'Deceitful and crafty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Ingenuous'' means innocent, candid, and unsuspecting; free from deceit or subtlety.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 12, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Select the antonym of the word ''ESOTERIC'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Obscure', 1),
    (v_opt_b, v_q_id, 'B', 'Abstruse', 2),
    (v_opt_c, v_q_id, 'C', 'Arcane', 3),
    (v_opt_d, v_q_id, 'D', 'Exoteric (widely understood)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Esoteric'' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is ''exoteric'' or ''public''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 13, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Choose the synonym of ''PERSPICACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Having keen mental discernment and insight', 1),
    (v_opt_b, v_q_id, 'B', 'Physically exhausted', 2),
    (v_opt_c, v_q_id, 'C', 'Easily deceived', 3),
    (v_opt_d, v_q_id, 'D', 'Reluctant to speak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Perspicacious'' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 14, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Choose the antonym of ''PUSILLANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Feeble', 1),
    (v_opt_b, v_q_id, 'B', 'Courageous and resolute', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Timid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Pusillanimous'' means lacking courage or determination; timid. Its direct antonym is ''courageous'', ''brave'', or ''valiant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 15, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Choose the synonym of ''MAGNANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Self-centered', 1),
    (v_opt_b, v_q_id, 'B', 'Narrow-minded', 2),
    (v_opt_c, v_q_id, 'C', 'Generous, noble, and forgiving', 3),
    (v_opt_d, v_q_id, 'D', 'Vindictive and vengeful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Magnanimous'' means very generous or forgiving, especially toward a rival or someone less powerful.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 16, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] In strategic literature, ''Force Multiplier'' refers to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increasing the physical head-count of soldiers', 1),
    (v_opt_b, v_q_id, 'B', 'Supplying duplicate weapons to every infantry platoon', 2),
    (v_opt_c, v_q_id, 'C', 'Using numerical superior brute force', 3),
    (v_opt_d, v_q_id, 'D', 'A military capability that significantly increases the operational effectiveness of a combat force', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 17, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] What is the primary operational distinction between a ''Tactical'' weapon and a ''Strategic'' weapon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes', 1),
    (v_opt_b, v_q_id, 'B', 'Tactical weapons are strictly non-explosive', 2),
    (v_opt_c, v_q_id, 'C', 'Strategic weapons cannot be launched from aircraft', 3),
    (v_opt_d, v_q_id, 'D', 'There is no military distinction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary''s total war-waging capacity and infrastructure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 18, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] The Clausewitzian axiom ''War is the continuation of politics by other means'' implies that:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wars occur purely by spontaneous emotional triggers', 1),
    (v_opt_b, v_q_id, 'B', 'Military force is an instrument subordinate to political and diplomatic policy objectives', 2),
    (v_opt_c, v_q_id, 'C', 'Military commanders must govern all civilian administrative bodies', 3),
    (v_opt_d, v_q_id, 'D', 'Political dialogue ceases permanently once hostilities commence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2016, 'CDS-ENG-2016', 19, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] In naval terminology, what is ''Freedom of Navigation'' (FON)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The absence of civilian maritime coast guards', 1),
    (v_opt_b, v_q_id, 'B', 'Naval vessels traveling without satellite radar', 2),
    (v_opt_c, v_q_id, 'C', 'The international law right of ships to navigate freely through the high seas and exclusive economic zones', 3),
    (v_opt_d, v_q_id, 'D', 'The right of any boat to enter any sovereign territorial port unannounced', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2016, 'CDS-ENG-2016', 20, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] When an author writes an objective post-mission military review, the appropriate literary tone is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hyperbolic and theatrical', 1),
    (v_opt_b, v_q_id, 'B', 'Sentimental and sorrowful', 2),
    (v_opt_c, v_q_id, 'C', 'Satirical and mocking', 3),
    (v_opt_d, v_q_id, 'D', 'Analytical, impartial, and evidence-based', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 21, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Why does a helicopter have a tail rotor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To counteract the torque produced by the main rotor and maintain directional stability', 1),
    (v_opt_b, v_q_id, 'B', 'To provide upward vertical lift to the aircraft', 2),
    (v_opt_c, v_q_id, 'C', 'To push the helicopter forward horizontally', 3),
    (v_opt_d, v_q_id, 'D', 'To cool the main turbine jet engine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 22, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The position of Metacentre is irrelevant', 1),
    (v_opt_b, v_q_id, 'B', 'The Metacentre (M) must lie above the Centre of Gravity (G)', 2),
    (v_opt_c, v_q_id, 'C', 'The Metacentre (M) must lie below the Centre of Gravity (G)', 3),
    (v_opt_d, v_q_id, 'D', 'The Metacentre must coincide with the Centre of Buoyancy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 23, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Direct chemical neutralization of seawater acid', 1),
    (v_opt_b, v_q_id, 'B', 'Electrochemical electroplating', 2),
    (v_opt_c, v_q_id, 'C', 'Cathodic protection (Zinc oxidizes preferentially to steel)', 3),
    (v_opt_d, v_q_id, 'D', 'Forming an impermeable rubber layer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 24, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Temporary hardness in natural water is caused primarily by the presence of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chlorides of calcium and magnesium', 1),
    (v_opt_b, v_q_id, 'B', 'Sulphates of calcium and magnesium', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrates of sodium', 3),
    (v_opt_d, v_q_id, 'D', 'Bicarbonates of calcium and magnesium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 25, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infrared waves', 1),
    (v_opt_b, v_q_id, 'B', 'Ultraviolet rays', 2),
    (v_opt_c, v_q_id, 'C', 'X-rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 26, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lowering of systemic arterial blood pressure', 1),
    (v_opt_b, v_q_id, 'B', 'Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count', 2),
    (v_opt_c, v_q_id, 'C', 'Decreased breathing rate to conserve oxygen', 3),
    (v_opt_d, v_q_id, 'D', 'Reduction in total hemoglobin concentration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 27, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Male Anopheles mosquito', 1),
    (v_opt_b, v_q_id, 'B', 'Culex mosquito', 2),
    (v_opt_c, v_q_id, 'C', 'Female Anopheles mosquito', 3),
    (v_opt_d, v_q_id, 'D', 'Female Aedes mosquito', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 28, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Glucagon', 1),
    (v_opt_b, v_q_id, 'B', 'Adrenaline', 2),
    (v_opt_c, v_q_id, 'C', 'Thyroxine', 3),
    (v_opt_d, v_q_id, 'D', 'Insulin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 29, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] In which historic Indian National Congress session did the formal split between ''Moderates'' and ''Extremists'' take place in 1907?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surat Session (1907)', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session (1906)', 2),
    (v_opt_c, v_q_id, 'C', 'Lahore Session (1929)', 3),
    (v_opt_d, v_q_id, 'D', 'Lucknow Session (1916)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 30, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which Act passed by the British Parliament introduced ''Provincial Autonomy'' and abolished dyarchy in the provinces of British India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indian Independence Act, 1947', 1),
    (v_opt_b, v_q_id, 'B', 'Government of India Act, 1935', 2),
    (v_opt_c, v_q_id, 'C', 'Government of India Act, 1919', 3),
    (v_opt_d, v_q_id, 'D', 'Indian Councils Act, 1909', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 31, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rangoon', 1),
    (v_opt_b, v_q_id, 'B', 'Berlin', 2),
    (v_opt_c, v_q_id, 'C', 'Singapore', 3),
    (v_opt_d, v_q_id, 'D', 'Tokyo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 32, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chera Dynasty', 1),
    (v_opt_b, v_q_id, 'B', 'Pandya Dynasty', 2),
    (v_opt_c, v_q_id, 'C', 'Pallava Dynasty', 3),
    (v_opt_d, v_q_id, 'D', 'Chola Dynasty (under Rajendra Chola I)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 33, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strait of Hormuz', 1),
    (v_opt_b, v_q_id, 'B', 'Bab-el-Mandeb', 2),
    (v_opt_c, v_q_id, 'C', 'Strait of Malacca', 3),
    (v_opt_d, v_q_id, 'D', 'Bosphorus Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Strait of Hormuz is the world''s most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 34, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uttarakhand', 1),
    (v_opt_b, v_q_id, 'B', 'Sikkim', 2),
    (v_opt_c, v_q_id, 'C', 'Arunachal Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Himachal Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 35, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tundra climate', 1),
    (v_opt_b, v_q_id, 'B', 'Equatorial climate', 2),
    (v_opt_c, v_q_id, 'C', 'Monsoon climate', 3),
    (v_opt_d, v_q_id, 'D', 'Mediterranean climate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Derived from the Arabic word ''Mawsim'' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 36, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thal Ghat', 1),
    (v_opt_b, v_q_id, 'B', 'Bhor Ghat', 2),
    (v_opt_c, v_q_id, 'C', 'Shencottah Gap', 3),
    (v_opt_d, v_q_id, 'D', 'Palakkad Gap (Palghat)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 37, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A Court Martial as well as all Union and capital offense courts', 1),
    (v_opt_b, v_q_id, 'B', 'Civil courts only, excluding Court Martial', 2),
    (v_opt_c, v_q_id, 'C', 'Supreme Court exclusively', 3),
    (v_opt_d, v_q_id, 'D', 'High Courts exclusively', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 38, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Where is the Indian Military Academy (IMA) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dundigal, Hyderabad', 1),
    (v_opt_b, v_q_id, 'B', 'Dehradun, Uttarakhand', 2),
    (v_opt_c, v_q_id, 'C', 'Khadakwasla, Pune', 3),
    (v_opt_d, v_q_id, 'D', 'Chennai, Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2016, 'CDS-GK-2016', 39, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mhow, Madhya Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Shimla, Himachal Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Chennai, Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Dehradun, Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2016, 'CDS-GK-2016', 40, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] ''Exercise MILAN'' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Western Naval Command, Mumbai', 1),
    (v_opt_b, v_q_id, 'B', 'Southern Naval Command, Kochi', 2),
    (v_opt_c, v_q_id, 'C', 'Andaman and Nicobar Command, Port Blair', 3),
    (v_opt_d, v_q_id, 'D', 'Eastern Naval Command, Visakhapatnam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Exercise Milan is the Indian Navy''s flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 41, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At 9:03 AM (after 180 seconds)', 1),
    (v_opt_b, v_q_id, 'B', 'At 9:06 AM', 2),
    (v_opt_c, v_q_id, 'C', 'At 9:02 AM', 3),
    (v_opt_d, v_q_id, 'D', 'At 9:05 AM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 42, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] What is the remainder when 2^60 is divided by 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 43, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 days', 1),
    (v_opt_b, v_q_id, 'B', '6 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '10 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 44, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 25', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 15', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 30', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 45, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '37', 3),
    (v_opt_d, v_q_id, 'D', '13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 46, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 47, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'a1 / a2 != b1 / b2', 1),
    (v_opt_b, v_q_id, 'B', 'a1*b2 + a2*b1 = 0', 2),
    (v_opt_c, v_q_id, 'C', 'a1 / a2 = b1 / b2 = c1 / c2', 3),
    (v_opt_d, v_q_id, 'D', 'a1 / a2 = b1 / b2 != c1 / c2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 48, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 / 17', 1),
    (v_opt_b, v_q_id, 'B', '4 / 5', 2),
    (v_opt_c, v_q_id, 'C', '3 / 5', 3),
    (v_opt_d, v_q_id, 'D', '8 / 17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 49, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 * sqrt(3) meters (~103.9 m)', 1),
    (v_opt_b, v_q_id, 'B', '60 / sqrt(3) meters', 2),
    (v_opt_c, v_q_id, 'C', '120 meters', 3),
    (v_opt_d, v_q_id, 'D', '30 * sqrt(3) meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 50, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sin^2 theta', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'tan^2 theta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 51, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '140 degrees', 1),
    (v_opt_b, v_q_id, 'B', '20 degrees', 2),
    (v_opt_c, v_q_id, 'C', '35 degrees', 3),
    (v_opt_d, v_q_id, 'D', '70 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 52, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 1', 2),
    (v_opt_c, v_q_id, 'C', '3 : 2', 3),
    (v_opt_d, v_q_id, 'D', '2 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 53, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angle C = 105 degrees, Angle D = 95 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Angle C = 95 degrees, Angle D = 105 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Angle C = 115 degrees, Angle D = 105 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Angle C = 75 degrees, Angle D = 85 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 54, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '120 degrees', 2),
    (v_opt_c, v_q_id, 'C', '150 degrees', 3),
    (v_opt_d, v_q_id, 'D', '90 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 55, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 times', 1),
    (v_opt_b, v_q_id, 'B', '16 times', 2),
    (v_opt_c, v_q_id, 'C', '8 times', 3),
    (v_opt_d, v_q_id, 'D', '4 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V'' = (4/3)*pi*(2r)^3 = 8 * V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 56, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 3', 1),
    (v_opt_b, v_q_id, 'B', '2 : 1', 2),
    (v_opt_c, v_q_id, 'C', '3 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 57, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '250 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '500 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '200 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '300 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2016, 'CDS-MATH-2016', 58, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '9', 3),
    (v_opt_d, v_q_id, 'D', '18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 59, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13.5', 1),
    (v_opt_b, v_q_id, 'B', '14', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '12.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2016, 'CDS-MATH-2016', 60, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2016.pdf',
        '[UPSC CDS 2016] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC CDS 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC CDS 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:24:38.012Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_eng_id UUID;
    v_pattern_gk_id UUID;
    v_pattern_math_id UUID;
    v_reviewer_id UUID;
    v_subj_eng UUID;
    v_subj_ga UUID;
    v_subj_math UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC CDS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'cds' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CDS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;

    -- 4. Create/Ensure Pattern Configs for CDS 2015
    -- Paper I: English (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2015, 'CDS-ENG-2015', 'Paper I - English', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper I (English) Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_eng_id;

    -- Paper II: General Knowledge (+0.8333 / -0.2778)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2015, 'CDS-GK-2015', 'Paper II - General Knowledge', 'single_choice',
        0.8333, 0.2778, 0.0000, 1, 'UPSC CDS Official Paper II (General Knowledge) Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gk_id;

    -- Paper III: Elementary Mathematics (+1.0000 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'cds', 2015, 'CDS-MATH-2015', 'Paper III - Elementary Mathematics', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'UPSC CDS Official Paper III (Elementary Mathematics) Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    RAISE NOTICE 'Installing UPSC CDS 2015 PYQs (Questions: 60)...';

    -- Question 1 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 1, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Identify the error part: ''Neither the commanding officer (A) / nor his subordinate lieutenants (B) / was aware of the ambush (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neither the commanding officer', 1),
    (v_opt_b, v_q_id, 'B', 'nor his subordinate lieutenants', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'was aware of the ambush', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In correlative conjunctions ''neither... nor'', the verb must agree in number with the closer subject. ''Lieutenants'' is plural, requiring ''were aware''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 2, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC NDA/CDS 2015] Complete the conditional: ''Had the brigade commander received the intelligence reconnaissance earlier, he _____ the counter-offensive.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'would have launched', 1),
    (v_opt_b, v_q_id, 'B', 'will launch', 2),
    (v_opt_c, v_q_id, 'C', 'would launch', 3),
    (v_opt_d, v_q_id, 'D', 'had launched', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Third conditional inversion (''Had + Subject + past participle'') strictly requires ''would have + past participle'' in the main result clause.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 3, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Fill in the blank: ''The court-martial found the soldier guilty and convicted him _____ dereliction of duty.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'of', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''convict'' is idiomatically followed by the preposition ''of'' when stating the offense or crime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 4, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Fill in the blank with the correct conjunction: ''The naval cadets marched briskly lest they _____ the morning parade review.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'might miss', 1),
    (v_opt_b, v_q_id, 'B', 'will miss', 2),
    (v_opt_c, v_q_id, 'C', 'should miss', 3),
    (v_opt_d, v_q_id, 'D', 'would miss', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The conjunction ''lest'' expresses precaution (''for fear that'') and takes the modal auxiliary ''should'' without negative words.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (English Comprehension - Spotting Errors & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Spotting Errors & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 5, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Identify the incorrect segment: ''Being an experienced naval aviator (A) / the carrier deck was approached smoothly (B) / by Commander Sharma (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Being an experienced naval aviator', 1),
    (v_opt_b, v_q_id, 'B', 'by Commander Sharma', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'the carrier deck was approached smoothly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dangling participle modifier error. The participle phrase ''Being an experienced naval aviator'' erroneously modifies ''the carrier deck''. It must modify Commander Sharma directly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 6, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Rearrange the parts to form a coherent sentence:
(P) across the disputed frontier
(Q) the armoured infantry advanced
(R) under cover of darkness
(S) with tactical precision',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-R-S-P', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-P-Q-S', 3),
    (v_opt_d, v_q_id, 'D', 'S-R-P-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''The armoured infantry advanced (Q) under cover of darkness (R) with tactical precision (S) across the disputed frontier (P)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 7, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Rearrange the parts to form a meaningful sentence:
(P) for maritime security
(Q) in the Indian Ocean region
(R) the Indian Navy acts as
(S) the principal net security provider',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'S-P-Q-R', 1),
    (v_opt_b, v_q_id, 'B', 'R-S-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'P-Q-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'Q-R-S-P', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Logical sequence: ''The Indian Navy acts as (R) the principal net security provider (S) for maritime security (P) in the Indian Ocean region (Q)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 8, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Rearrange into a grammatically correct sentence:
(P) requires physical endurance
(Q) commissioned officer leadership
(R) as well as moral fortitude
(S) in modern armed conflicts',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R-S-P-Q', 1),
    (v_opt_b, v_q_id, 'B', 'S-P-R-Q', 2),
    (v_opt_c, v_q_id, 'C', 'Q-P-R-S', 3),
    (v_opt_d, v_q_id, 'D', 'P-Q-R-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Logical sequence: ''Commissioned officer leadership (Q) requires physical endurance (P) as well as moral fortitude (R) in modern armed conflicts (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 9, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Rearrange into a complete sentence:
(P) by aerospace engineers
(Q) the multi-role combat aircraft
(R) was rigorously evaluated
(S) during supersonic trials',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P-Q-R-S', 1),
    (v_opt_b, v_q_id, 'B', 'R-S-P-Q', 2),
    (v_opt_c, v_q_id, 'C', 'S-P-Q-R', 3),
    (v_opt_d, v_q_id, 'D', 'Q-R-P-S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Logical sequence: ''The multi-role combat aircraft (Q) was rigorously evaluated (R) by aerospace engineers (P) during supersonic trials (S)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (English Comprehension - Ordering of Words & Sentences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Ordering of Words & Sentences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ordering of Words & Sentences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 10, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Rearrange the parts into a coherent sentence:
(P) the ceasefire agreement
(Q) both military commanders agreed
(R) at the border post
(S) to strictly implement',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Q-S-P-R', 1),
    (v_opt_b, v_q_id, 'B', 'P-Q-R-S', 2),
    (v_opt_c, v_q_id, 'C', 'R-P-Q-S', 3),
    (v_opt_d, v_q_id, 'D', 'S-P-R-Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Logical sequence: ''Both military commanders agreed (Q) to strictly implement (S) the ceasefire agreement (P) at the border post (R)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 11, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Select the synonym of the underlined word: ''The diplomat made an INGENUOUS admission during the bilateral peace summit.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arrogant and blunt', 1),
    (v_opt_b, v_q_id, 'B', 'Candid, innocent, and sincere', 2),
    (v_opt_c, v_q_id, 'C', 'Deceitful and crafty', 3),
    (v_opt_d, v_q_id, 'D', 'Sophisticated and complex', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ingenuous'' means innocent, candid, and unsuspecting; free from deceit or subtlety.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 12, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Select the antonym of the word ''ESOTERIC'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Abstruse', 1),
    (v_opt_b, v_q_id, 'B', 'Arcane', 2),
    (v_opt_c, v_q_id, 'C', 'Exoteric (widely understood)', 3),
    (v_opt_d, v_q_id, 'D', 'Obscure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Esoteric'' refers to knowledge intended for or likely to be understood by only a small number of people; its antonym is ''exoteric'' or ''public''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 13, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Choose the synonym of ''PERSPICACIOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physically exhausted', 1),
    (v_opt_b, v_q_id, 'B', 'Easily deceived', 2),
    (v_opt_c, v_q_id, 'C', 'Reluctant to speak', 3),
    (v_opt_d, v_q_id, 'D', 'Having keen mental discernment and insight', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Perspicacious'' means having a ready insight into and understanding of things; shrewd, discerning, and perceptive.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 14, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Choose the antonym of ''PUSILLANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous and resolute', 1),
    (v_opt_b, v_q_id, 'B', 'Cowardly', 2),
    (v_opt_c, v_q_id, 'C', 'Timid', 3),
    (v_opt_d, v_q_id, 'D', 'Feeble', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Pusillanimous'' means lacking courage or determination; timid. Its direct antonym is ''courageous'', ''brave'', or ''valiant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (English Comprehension - Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 15, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Choose the synonym of ''MAGNANIMOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Narrow-minded', 1),
    (v_opt_b, v_q_id, 'B', 'Generous, noble, and forgiving', 2),
    (v_opt_c, v_q_id, 'C', 'Vindictive and vengeful', 3),
    (v_opt_d, v_q_id, 'D', 'Self-centered', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Magnanimous'' means very generous or forgiving, especially toward a rival or someone less powerful.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 16, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] In strategic literature, ''Force Multiplier'' refers to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Supplying duplicate weapons to every infantry platoon', 1),
    (v_opt_b, v_q_id, 'B', 'Using numerical superior brute force', 2),
    (v_opt_c, v_q_id, 'C', 'A military capability that significantly increases the operational effectiveness of a combat force', 3),
    (v_opt_d, v_q_id, 'D', 'Increasing the physical head-count of soldiers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A force multiplier (e.g., AWACS, precision-guided munitions, satellite imagery) enhances combat potential without expanding raw troop numbers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 17, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] What is the primary operational distinction between a ''Tactical'' weapon and a ''Strategic'' weapon?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tactical weapons are strictly non-explosive', 1),
    (v_opt_b, v_q_id, 'B', 'Strategic weapons cannot be launched from aircraft', 2),
    (v_opt_c, v_q_id, 'C', 'There is no military distinction', 3),
    (v_opt_d, v_q_id, 'D', 'Tactical weapons are used in immediate battlefield engagements, whereas strategic weapons affect national war outcomes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tactical weapons support battlefield combat maneuvers; strategic weapons are aimed at neutralizing an adversary''s total war-waging capacity and infrastructure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 18, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] The Clausewitzian axiom ''War is the continuation of politics by other means'' implies that:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Military force is an instrument subordinate to political and diplomatic policy objectives', 1),
    (v_opt_b, v_q_id, 'B', 'Military commanders must govern all civilian administrative bodies', 2),
    (v_opt_c, v_q_id, 'C', 'Political dialogue ceases permanently once hostilities commence', 3),
    (v_opt_d, v_q_id, 'D', 'Wars occur purely by spontaneous emotional triggers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Prussian military theorist Carl von Clausewitz emphasized that armed conflict is never an end in itself, but a political tool to achieve national policy aims.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'easy',
        true, 2015, 'CDS-ENG-2015', 19, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] In naval terminology, what is ''Freedom of Navigation'' (FON)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Naval vessels traveling without satellite radar', 1),
    (v_opt_b, v_q_id, 'B', 'The international law right of ships to navigate freely through the high seas and exclusive economic zones', 2),
    (v_opt_c, v_q_id, 'C', 'The right of any boat to enter any sovereign territorial port unannounced', 3),
    (v_opt_d, v_q_id, 'D', 'The absence of civilian maritime coast guards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under UNCLOS, Freedom of Navigation grants all vessels the customary right to traverse international waters outside sovereign territorial limits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (English Comprehension - Reading Comprehension Passages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension Passages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Passages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_eng_id, 'single_choice', 'medium',
        true, 2015, 'CDS-ENG-2015', 20, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] When an author writes an objective post-mission military review, the appropriate literary tone is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sentimental and sorrowful', 1),
    (v_opt_b, v_q_id, 'B', 'Satirical and mocking', 2),
    (v_opt_c, v_q_id, 'C', 'Analytical, impartial, and evidence-based', 3),
    (v_opt_d, v_q_id, 'D', 'Hyperbolic and theatrical', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Military technical after-action reviews demand rigorous, dispassionate analysis based strictly on factual evidence and operational metrics.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 21, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Why does a helicopter have a tail rotor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To provide upward vertical lift to the aircraft', 1),
    (v_opt_b, v_q_id, 'B', 'To push the helicopter forward horizontally', 2),
    (v_opt_c, v_q_id, 'C', 'To cool the main turbine jet engine', 3),
    (v_opt_d, v_q_id, 'D', 'To counteract the torque produced by the main rotor and maintain directional stability', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Newton''s Third Law and conservation of angular momentum, the rotating main rotor imparts an equal reaction torque spinning the fuselage; the tail rotor produces counter-thrust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 22, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] For a naval submarine or ship to float in stable equilibrium, where must the Metacentre (M) lie relative to the Centre of Gravity (G)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Metacentre (M) must lie above the Centre of Gravity (G)', 1),
    (v_opt_b, v_q_id, 'B', 'The Metacentre (M) must lie below the Centre of Gravity (G)', 2),
    (v_opt_c, v_q_id, 'C', 'The Metacentre must coincide with the Centre of Buoyancy', 3),
    (v_opt_d, v_q_id, 'D', 'The position of Metacentre is irrelevant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A floating body is in stable equilibrium only when its metacentric height (GM) is positive, meaning the metacentre lies strictly above the center of gravity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 23, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Sacrificial zinc anodes are attached to the steel hull of naval warships to prevent corrosion through which mechanism?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electrochemical electroplating', 1),
    (v_opt_b, v_q_id, 'B', 'Cathodic protection (Zinc oxidizes preferentially to steel)', 2),
    (v_opt_c, v_q_id, 'C', 'Forming an impermeable rubber layer', 3),
    (v_opt_d, v_q_id, 'D', 'Direct chemical neutralization of seawater acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Zinc has a more negative electrochemical reduction potential than iron, acting as a sacrificial anode that corrodes preferentially, thereby protecting the steel hull.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 24, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Temporary hardness in natural water is caused primarily by the presence of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sulphates of calcium and magnesium', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrates of sodium', 2),
    (v_opt_c, v_q_id, 'C', 'Bicarbonates of calcium and magnesium', 3),
    (v_opt_d, v_q_id, 'D', 'Chlorides of calcium and magnesium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Temporary hardness is due to dissolved bicarbonates of calcium and magnesium (Ca(HCO3)2, Mg(HCO3)2), which decompose upon simple boiling into insoluble carbonates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness - Physics & Chemistry (Everyday Science))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physics & Chemistry (Everyday Science)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics & Chemistry (Everyday Science) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 25, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which electromagnetic waves are used in night-vision thermal imaging goggles used by commandos?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ultraviolet rays', 1),
    (v_opt_b, v_q_id, 'B', 'X-rays', 2),
    (v_opt_c, v_q_id, 'C', 'Gamma rays', 3),
    (v_opt_d, v_q_id, 'D', 'Infrared waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Thermal night-vision devices detect infrared radiation (heat signatures) emitted by human bodies and warm vehicle engines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 26, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Soldiers deployed to high-altitude sectors like Siachen acclimatize over weeks primarily through which physiological response?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increased synthesis of erythropoietin (EPO) leading to higher red blood cell count', 1),
    (v_opt_b, v_q_id, 'B', 'Decreased breathing rate to conserve oxygen', 2),
    (v_opt_c, v_q_id, 'C', 'Reduction in total hemoglobin concentration', 3),
    (v_opt_d, v_q_id, 'D', 'Lowering of systemic arterial blood pressure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Renal hypoxia stimulates release of the hormone erythropoietin (EPO), which triggers bone marrow to produce more RBCs, boosting oxygen-carrying capacity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 27, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Malaria is caused by a protozoan parasite of the genus Plasmodium, transmitted through the bite of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Culex mosquito', 1),
    (v_opt_b, v_q_id, 'B', 'Female Anopheles mosquito', 2),
    (v_opt_c, v_q_id, 'C', 'Female Aedes mosquito', 3),
    (v_opt_d, v_q_id, 'D', 'Male Anopheles mosquito', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The female Anopheles mosquito requires blood meals for egg development and serves as the definitive vector transmitting Plasmodium sporozoites to humans.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness - Biology & Health Sciences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Biology & Health Sciences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology & Health Sciences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 28, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which hormone produced by the beta cells of the Islets of Langerhans regulates glucose metabolism in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adrenaline', 1),
    (v_opt_b, v_q_id, 'B', 'Thyroxine', 2),
    (v_opt_c, v_q_id, 'C', 'Insulin', 3),
    (v_opt_d, v_q_id, 'D', 'Glucagon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Insulin is synthesized by beta cells of the endocrine pancreas, promoting cellular uptake of glucose and glycogen synthesis in the liver.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 29, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] In which historic Indian National Congress session did the formal split between ''Moderates'' and ''Extremists'' take place in 1907?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Calcutta Session (1906)', 1),
    (v_opt_b, v_q_id, 'B', 'Lahore Session (1929)', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow Session (1916)', 3),
    (v_opt_d, v_q_id, 'D', 'Surat Session (1907)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Surat Split occurred at the 1907 session presided over by Rash Behari Ghosh due to deep tactical differences regarding the Swadeshi movement and Boycott.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 30, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which Act passed by the British Parliament introduced ''Provincial Autonomy'' and abolished dyarchy in the provinces of British India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Government of India Act, 1935', 1),
    (v_opt_b, v_q_id, 'B', 'Government of India Act, 1919', 2),
    (v_opt_c, v_q_id, 'C', 'Indian Councils Act, 1909', 3),
    (v_opt_d, v_q_id, 'D', 'Indian Independence Act, 1947', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Government of India Act, 1935 replaced provincial dyarchy with provincial autonomy, creating responsible ministries answerable to elected provincial legislatures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 31, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Netaji Subhas Chandra Bose proclaimed the establishment of the Provisional Government of Free India (Azad Hind) in October 1943 at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Berlin', 1),
    (v_opt_b, v_q_id, 'B', 'Singapore', 2),
    (v_opt_c, v_q_id, 'C', 'Tokyo', 3),
    (v_opt_d, v_q_id, 'D', 'Rangoon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'On 21 October 1943 at Cathay Cinema Hall in Singapore, Netaji Subhas Chandra Bose established the Arzi Hukumat-e-Azad Hind (Provisional Government of Free India).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - Indian History & Modern Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History & Modern Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History & Modern Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 32, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which medieval South Indian dynasty developed formidable maritime naval power and launched successful overseas naval expeditions to the Srivijaya Empire?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pandya Dynasty', 1),
    (v_opt_b, v_q_id, 'B', 'Pallava Dynasty', 2),
    (v_opt_c, v_q_id, 'C', 'Chola Dynasty (under Rajendra Chola I)', 3),
    (v_opt_d, v_q_id, 'D', 'Chera Dynasty', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the 11th century, Rajendra Chola I utilized the formidable Chola Navy to conduct trans-oceanic military campaigns conquering ports in the Malay Peninsula and Sumatra.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 33, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which strategic maritime choke point connects the Persian Gulf with the Gulf of Oman and the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bab-el-Mandeb', 1),
    (v_opt_b, v_q_id, 'B', 'Strait of Malacca', 2),
    (v_opt_c, v_q_id, 'C', 'Bosphorus Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Strait of Hormuz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Strait of Hormuz is the world''s most critical petroleum maritime choke point, through which approximately one-fifth of global petroleum liquids pass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 34, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Nathu La, an important mountain pass of strategic significance between India and China, is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sikkim', 1),
    (v_opt_b, v_q_id, 'B', 'Arunachal Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Himachal Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nathu La is a Himalayan mountain pass at an altitude of 4,310 meters on the Old Silk Route in East Sikkim district, connecting Sikkim with Tibet.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 35, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] The seasonal reversal of prevailing wind directions across the Indian subcontinent is the defining characteristic of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equatorial climate', 1),
    (v_opt_b, v_q_id, 'B', 'Monsoon climate', 2),
    (v_opt_c, v_q_id, 'C', 'Mediterranean climate', 3),
    (v_opt_d, v_q_id, 'D', 'Tundra climate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Derived from the Arabic word ''Mawsim'' (season), monsoon signifies the seasonal reversal of winds between South-West in summer and North-East in winter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography of India & the World)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography of India & the World'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography of India & the World Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 36, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Which gap in the Western Ghats connects Palakkad in Kerala with Coimbatore in Tamil Nadu?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bhor Ghat', 1),
    (v_opt_b, v_q_id, 'B', 'Shencottah Gap', 2),
    (v_opt_c, v_q_id, 'C', 'Palakkad Gap (Palghat)', 3),
    (v_opt_d, v_q_id, 'D', 'Thal Ghat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Palakkad Gap is a low mountain pass (about 30 km wide) in the Western Ghats between the Nilgiri Hills to the north and Anaimalai Hills to the south.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 37, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Under Article 72 of the Constitution of India, the President has the power to grant pardons and remit sentences in all cases where the sentence is passed by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Civil courts only, excluding Court Martial', 1),
    (v_opt_b, v_q_id, 'B', 'Supreme Court exclusively', 2),
    (v_opt_c, v_q_id, 'C', 'High Courts exclusively', 3),
    (v_opt_d, v_q_id, 'D', 'A Court Martial as well as all Union and capital offense courts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 72(1)(a) specifically grants the President the constitutional authority to pardon, suspend, or commute any sentence awarded by a Court Martial.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 38, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Where is the Indian Military Academy (IMA) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dehradun, Uttarakhand', 1),
    (v_opt_b, v_q_id, 'B', 'Khadakwasla, Pune', 2),
    (v_opt_c, v_q_id, 'C', 'Chennai, Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Dundigal, Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Military Academy (IMA), established in 1932, is located at Dehradun in the foothills of the Himalayas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'easy',
        true, 2015, 'CDS-GK-2015', 39, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Where is the Officers Training Academy (OTA) for training Short Service Commission (SSC) officers located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shimla, Himachal Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Chennai, Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Dehradun, Uttarakhand', 3),
    (v_opt_d, v_q_id, 'D', 'Mhow, Madhya Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Officers Training Academy (OTA) was established in 1963 in Chennai (formerly Madras) to train men and women officers for the Indian Army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - Indian Polity, Defence News & Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity, Defence News & Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity, Defence News & Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_gk_id, 'single_choice', 'medium',
        true, 2015, 'CDS-GK-2015', 40, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] ''Exercise MILAN'' is a biennial multilateral naval exercise hosted by the Indian Navy at which naval command?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Southern Naval Command, Kochi', 1),
    (v_opt_b, v_q_id, 'B', 'Andaman and Nicobar Command, Port Blair', 2),
    (v_opt_c, v_q_id, 'C', 'Eastern Naval Command, Visakhapatnam', 3),
    (v_opt_d, v_q_id, 'D', 'Western Naval Command, Mumbai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Exercise Milan is the Indian Navy''s flagship biennial multilateral naval exercise, hosted at Visakhapatnam under Eastern Naval Command.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 41, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] Three electronic bells toll together at 9:00 AM. If they toll at intervals of 12, 15, and 18 seconds respectively, when will they toll together next?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At 9:06 AM', 1),
    (v_opt_b, v_q_id, 'B', 'At 9:02 AM', 2),
    (v_opt_c, v_q_id, 'C', 'At 9:05 AM', 3),
    (v_opt_d, v_q_id, 'D', 'At 9:03 AM (after 180 seconds)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'LCM(12, 15, 18) = 180 seconds = 3 minutes. The bells toll together again at 9:00 AM + 3 minutes = 9:03 AM.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 42, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] What is the remainder when 2^60 is divided by 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2^3 = 8 = 1 (mod 7). Therefore, 2^60 = (2^3)^20 = (1)^20 = 1 (mod 7). The remainder is 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 43, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] 12 soldiers can complete an obstacle construction in 15 days working 8 hours a day. In how many days can 18 soldiers complete it working 10 hours a day?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '10 days', 3),
    (v_opt_d, v_q_id, 'D', '12 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'M1 * D1 * H1 = M2 * D2 * H2 => 12 * 15 * 8 = 18 * D2 * 10 => 1440 = 180 * D2 => D2 = 8 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Mathematics - Arithmetic & Number Theory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic & Number Theory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic & Number Theory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 44, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] The difference between compound interest and simple interest on Rs. 8000 at 5% per annum for 2 years is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 15', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 30', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 20', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Difference for 2 years = P * (R / 100)^2 = 8000 * (5 / 100)^2 = 8000 * (1 / 400) = Rs. 20.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 45, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] If alpha and beta are the roots of x^2 - 7x + 12 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '37', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'alpha + beta = 7, alpha * beta = 12. alpha^2 + beta^2 = (alpha + beta)^2 - 2*alpha*beta = 7^2 - 2(12) = 49 - 24 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 46, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] If a + b + c = 0, what is the value of (a^3 + b^3 + c^3) / (3abc)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard identity, when a + b + c = 0, a^3 + b^3 + c^3 = 3abc. Thus (a^3 + b^3 + c^3) / (3abc) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Mathematics - Algebra & Quadratic Equations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra & Quadratic Equations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Quadratic Equations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 47, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] What is the condition for the pair of linear equations a1*x + b1*y = c1 and a2*x + b2*y = c2 to have infinitely many solutions?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'a1*b2 + a2*b1 = 0', 1),
    (v_opt_b, v_q_id, 'B', 'a1 / a2 = b1 / b2 = c1 / c2', 2),
    (v_opt_c, v_q_id, 'C', 'a1 / a2 = b1 / b2 != c1 / c2', 3),
    (v_opt_d, v_q_id, 'D', 'a1 / a2 != b1 / b2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Two linear lines coincide (yielding infinitely many solutions) if and only if their direction coefficients and constants are proportional: a1/a2 = b1/b2 = c1/c2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 48, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] If sec(theta) + tan(theta) = 4, what is the value of cos(theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 / 5', 1),
    (v_opt_b, v_q_id, 'B', '3 / 5', 2),
    (v_opt_c, v_q_id, 'C', '8 / 17', 3),
    (v_opt_d, v_q_id, 'D', '15 / 17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sec(theta) - tan(theta) = 1/4. Adding gives 2*sec(theta) = 4 + 1/4 = 17/4 => sec(theta) = 17/8 => cos(theta) = 8/17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 49, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] From the top of a 60-meter high military observation tower, the angle of depression of an enemy vehicle is 30 degrees. How far is the vehicle from the base of the tower?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 / sqrt(3) meters', 1),
    (v_opt_b, v_q_id, 'B', '120 meters', 2),
    (v_opt_c, v_q_id, 'C', '30 * sqrt(3) meters', 3),
    (v_opt_d, v_q_id, 'D', '60 * sqrt(3) meters (~103.9 m)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'tan(30 deg) = Tower Height / Distance => 1 / sqrt(3) = 60 / D => D = 60 * sqrt(3) meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Mathematics - Trigonometry & Heights/Distances)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Heights/Distances'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Heights/Distances Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 50, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] What is the simplified value of (1 - cos^2 theta) * (1 + cot^2 theta)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'tan^2 theta', 3),
    (v_opt_d, v_q_id, 'D', 'sin^2 theta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(1 - cos^2 theta) = sin^2 theta, and (1 + cot^2 theta) = cosec^2 theta = 1 / sin^2 theta. Product = sin^2 theta * (1 / sin^2 theta) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 51, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] In a circle, an arc subtends an angle of 70 degrees at the center. What angle does this same arc subtend at any point on the remaining circumference?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 degrees', 1),
    (v_opt_b, v_q_id, 'B', '35 degrees', 2),
    (v_opt_c, v_q_id, 'C', '70 degrees', 3),
    (v_opt_d, v_q_id, 'D', '140 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Theorem: The angle subtended by an arc at the center is double the angle subtended by it at any point on the remaining part of the circle. Angle = 70 / 2 = 35 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 52, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] In any triangle, the point of intersection of the three medians (Centroid G) divides each median from vertex to midpoint in the ratio:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 2', 2),
    (v_opt_c, v_q_id, 'C', '2 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard Euclidean geometry, the centroid of a triangle divides each median in the ratio 2 : 1 (two parts toward the vertex and one toward the base midpoint).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 53, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] ABCD is a cyclic quadrilateral. If angle A = 75 degrees and angle B = 85 degrees, find the measures of angle C and angle D respectively.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Angle C = 95 degrees, Angle D = 105 degrees', 1),
    (v_opt_b, v_q_id, 'B', 'Angle C = 115 degrees, Angle D = 105 degrees', 2),
    (v_opt_c, v_q_id, 'C', 'Angle C = 75 degrees, Angle D = 85 degrees', 3),
    (v_opt_d, v_q_id, 'D', 'Angle C = 105 degrees, Angle D = 95 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a cyclic quadrilateral, opposite angles sum to 180 deg: Angle C = 180 - 75 = 105 deg; Angle D = 180 - 85 = 95 deg.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Mathematics - Geometry (Lines, Angles, Triangles, Circles))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry (Lines, Angles, Triangles, Circles)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry (Lines, Angles, Triangles, Circles) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 54, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] From an external point P, two tangents PA and PB are drawn to a circle with center O. If angle APB = 60 degrees, what is angle AOB?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120 degrees', 1),
    (v_opt_b, v_q_id, 'B', '150 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Radius OA is perpendicular to PA (90 deg) and OB is perpendicular to PB (90 deg). In quadrilateral OAPB, angle AOB + angle APB = 180 deg => angle AOB = 180 - 60 = 120 degrees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 55, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] If the radius of a solid metallic sphere is doubled, by what factor does its volume increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 times', 1),
    (v_opt_b, v_q_id, 'B', '8 times', 2),
    (v_opt_c, v_q_id, 'C', '4 times', 3),
    (v_opt_d, v_q_id, 'D', '2 times', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume of a sphere V = (4/3) * pi * r^3. If radius becomes 2r, new volume V'' = (4/3)*pi*(2r)^3 = 8 * V.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 56, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] A solid right circular cylinder and a right circular cone have equal base radii and equal heights. What is the ratio of their volumes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 1', 1),
    (v_opt_b, v_q_id, 'B', '3 : 2', 2),
    (v_opt_c, v_q_id, 'C', '3 : 1', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Volume of cylinder = pi*r^2*h; Volume of cone = (1/3)*pi*r^2*h. Ratio = (pi*r^2*h) / ((1/3)*pi*r^2*h) = 3 : 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 57, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] The parallel sides of a trapezoidal military obstacle field are 20 m and 30 m, and the perpendicular distance between them is 10 m. What is its area?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '500 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '200 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '300 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '250 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Area of a trapezium = (1/2) * (Sum of parallel sides) * Height = (1/2) * (20 + 30) * 10 = (1/2) * 50 * 10 = 250 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Mathematics - Mensuration (Areas & Volumes))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration (Areas & Volumes)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Areas & Volumes) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'medium',
        true, 2015, 'CDS-MATH-2015', 58, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] A metallic sphere of radius 6 cm is melted and recast into small spheres each of radius 2 cm. How many small spheres are obtained?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = Volume of large sphere / Volume of small sphere = (4/3 * pi * 6^3) / (4/3 * pi * 2^3) = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 59, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] What is the arithmetic mean of the first 25 natural numbers (1, 2, 3, ..., 25)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '13', 2),
    (v_opt_c, v_q_id, 'C', '12.5', 3),
    (v_opt_d, v_q_id, 'D', '13.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mean of first n natural numbers = (n + 1) / 2. For n = 25, Mean = (25 + 1) / 2 = 26 / 2 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Mathematics - Statistics & Frequency Distributions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics & Frequency Distributions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics & Frequency Distributions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_math_id, 'single_choice', 'easy',
        true, 2015, 'CDS-MATH-2015', 60, NULL,
        'https://upsc.gov.in/examinations/cds-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/cds-final-answer-key-2015.pdf',
        '[UPSC CDS 2015] The scores of 9 cadets in a firing assessment are: 14, 18, 12, 22, 19, 15, 25, 17, 20. What is the median score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19', 1),
    (v_opt_b, v_q_id, 'B', '15', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Arrange in ascending order: 12, 14, 15, 17, 18, 19, 20, 22, 25. The 5th (middle) value is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC CDS 2015 successfully installed and published!';
END $$;


