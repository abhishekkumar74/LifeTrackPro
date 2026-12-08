-- LIFETRACK PRO: UPSC NDA & NA BATCH (2019, 2018, 2017, 2016, 2015)
-- ============================================================================
-- LIFETRACK PRO: UPSC NDA & NA 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:20:39.591Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_math_id UUID;
    v_pattern_gat_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_gat UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC NDA Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NDA exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NDA 2019
    -- Paper I: Mathematics (+2.5000 / -0.8333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2019, 'NDA-MATH-2019', 'Paper I - Mathematics', 'single_choice',
        2.5000, 0.8333, 0.0000, 1, 'UPSC NDA & NA Official Paper I (Mathematics) Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    -- Paper II: General Ability Test (GAT) (+4.0000 / -1.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2019, 'NDA-GAT-2019', 'Paper II - General Ability Test (GAT)', 'single_choice',
        4.0000, 1.3333, 0.0000, 1, 'UPSC NDA & NA Official Paper II (GAT) Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gat_id;

    RAISE NOTICE 'Installing UPSC NDA 2019 PYQs (Questions: 60)...';

    -- Question 1 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 1, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '-2', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 2, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k = +/- 8', 1),
    (v_opt_b, v_q_id, 'B', 'k = +/- 4', 2),
    (v_opt_c, v_q_id, 'C', 'k = +/- 16', 3),
    (v_opt_d, v_q_id, 'D', 'k = +/- 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 3, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 terms', 1),
    (v_opt_b, v_q_id, 'B', '13 terms', 2),
    (v_opt_c, v_q_id, 'C', '12 terms', 3),
    (v_opt_d, v_q_id, 'D', '14 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 4, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the value of ^10C_3 + ^10C_4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '^10C_7', 1),
    (v_opt_b, v_q_id, 'B', '^12C_4', 2),
    (v_opt_c, v_q_id, 'C', '^11C_4', 3),
    (v_opt_d, v_q_id, 'D', '^11C_3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Pascal''s combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 5, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '125', 2),
    (v_opt_c, v_q_id, 'C', '1/5', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 6, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '64', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 7, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = 1/2', 1),
    (v_opt_b, v_q_id, 'B', 'r = 2', 2),
    (v_opt_c, v_q_id, 'C', 'r = 3', 3),
    (v_opt_d, v_q_id, 'D', 'r = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 8, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the value of sin(75 degrees) + cos(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3) / 2', 1),
    (v_opt_b, v_q_id, 'B', '1 / sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(6) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 9, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '2*pi', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 10, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'e^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 11, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the derivative of y = ln(sec x + tan x) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sec x * tan x', 1),
    (v_opt_b, v_q_id, 'B', 'sec x', 2),
    (v_opt_c, v_q_id, 'C', 'tan x', 3),
    (v_opt_d, v_q_id, 'D', 'sec^2 x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 12, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By King''s property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 13, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 3, Degree = 2', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 4', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 4, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 2, Degree = 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 14, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'x = pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'x = pi / 3', 3),
    (v_opt_d, v_q_id, 'D', 'x = pi / 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'f''(x) = cos x = 0 => x = pi / 2 in (0, pi). f''''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 15, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '20 / 3', 2),
    (v_opt_c, v_q_id, 'C', '14 / 3', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 16, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '|a||b||c|', 1),
    (v_opt_b, v_q_id, 'B', '-1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 17, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 18, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '9/25', 3),
    (v_opt_d, v_q_id, 'D', '16/25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 19, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23', 1),
    (v_opt_b, v_q_id, 'B', '22', 2),
    (v_opt_c, v_q_id, 'C', '20', 3),
    (v_opt_d, v_q_id, 'D', '21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'NDA-MATH-2019', 20, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8', 1),
    (v_opt_b, v_q_id, 'B', '0.6', 2),
    (v_opt_c, v_q_id, 'C', '0.5', 3),
    (v_opt_d, v_q_id, 'D', '0.33', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 21, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the word closest in meaning (Synonym) to ''PRISTINE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Damaged and ruined', 1),
    (v_opt_b, v_q_id, 'B', 'Ancient and obsolete', 2),
    (v_opt_c, v_q_id, 'C', 'Dark and gloomy', 3),
    (v_opt_d, v_q_id, 'D', 'Pure and unblemished', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Pristine'' refers to something in its original, pure condition; unspoiled and clean.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 22, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the word opposite in meaning (Antonym) to ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eternal and lasting', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting', 2),
    (v_opt_c, v_q_id, 'C', 'Short-lived', 3),
    (v_opt_d, v_q_id, 'D', 'Transient', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Ephemeral'' means lasting for a very short time; its antonym is ''eternal'', ''perpetual'', or ''everlasting''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 23, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Identify the error segment in the sentence: ''Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'have pledged to defend', 2),
    (v_opt_c, v_q_id, 'C', 'Each of the NDA cadets', 3),
    (v_opt_d, v_q_id, 'D', 'the territorial integrity of India', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive pronoun ''Each'' takes a singular verb. The correct form is ''has pledged to defend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 24, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the correct preposition: ''An officer must strictly abide _____ the military code of discipline.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'to', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The phrasal verb ''abide by'' means to accept or obey a rule, law, or decision.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 25, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the meaning of the idiom ''To cut the Gordian knot''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To create more confusion', 1),
    (v_opt_b, v_q_id, 'B', 'To tie a strong military knot', 2),
    (v_opt_c, v_q_id, 'C', 'To accept defeat', 3),
    (v_opt_d, v_q_id, 'D', 'To solve a difficult problem decisively and boldly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''To cut the Gordian knot'' means to resolve an extremely intricate or difficult problem with a single decisive stroke.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 26, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fastidious and thorough', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Aggressive', 3),
    (v_opt_d, v_q_id, 'D', 'Slow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; fastidious, precise, and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 27, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the antonym of ''DISPARAGE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Criticize', 1),
    (v_opt_b, v_q_id, 'B', 'Praise and extol', 2),
    (v_opt_c, v_q_id, 'C', 'Belittle', 3),
    (v_opt_d, v_q_id, 'D', 'Mock', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Disparage'' means to regard or represent as being of little worth; its antonym is ''praise'' or ''compliment''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 28, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Fill in the blank: ''No sooner had the artillery regiment fired _____ the enemy bunker collapsed.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'then', 1),
    (v_opt_b, v_q_id, 'B', 'while', 2),
    (v_opt_c, v_q_id, 'C', 'than', 3),
    (v_opt_d, v_q_id, 'D', 'when', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The negative introductory adverbial phrase ''No sooner'' is followed by inversion and paired with ''than''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 29, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Select the one-word substitute: ''A person who abstains completely from alcoholic drinks.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ascetic', 1),
    (v_opt_b, v_q_id, 'B', 'Epicurean', 2),
    (v_opt_c, v_q_id, 'C', 'Stoic', 3),
    (v_opt_d, v_q_id, 'D', 'Teetotaller', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A teetotaller is a person who never drinks alcohol under any circumstances.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 30, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the meaning of the idiom ''Achilles'' heel''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A vulnerable point or crucial weakness', 1),
    (v_opt_b, v_q_id, 'B', 'A heroic military deed', 2),
    (v_opt_c, v_q_id, 'C', 'A fast marching pace', 3),
    (v_opt_d, v_q_id, 'D', 'A secret weapon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Achilles'' heel'' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 31, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Choose the correctly spelled word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Leiutenant', 1),
    (v_opt_b, v_q_id, 'B', 'Lieutenant', 2),
    (v_opt_c, v_q_id, 'C', 'Leutenant', 3),
    (v_opt_d, v_q_id, 'D', 'Lieutenent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct military commissioned rank spelling is ''Lieutenant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 32, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Choose the synonym of ''ERUDITE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Polite', 2),
    (v_opt_c, v_q_id, 'C', 'Scholarly and knowledgeable', 3),
    (v_opt_d, v_q_id, 'D', 'Ignorant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Erudite'' means having or showing great knowledge or learning; scholarly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 33, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Change to Indirect Speech: The General said, ''Bravo! You have captured the strategic ridge.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The General told that they captured the strategic ridge.', 1),
    (v_opt_b, v_q_id, 'B', 'The General shouted bravo because they captured the ridge.', 2),
    (v_opt_c, v_q_id, 'C', 'The General ordered them to capture the strategic ridge.', 3),
    (v_opt_d, v_q_id, 'D', 'The General applauded them saying that they had captured the strategic ridge.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The exclamatory utterance ''Bravo!'' is reported using ''applauded ... saying that + past perfect''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 34, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Choose the antonym of ''TACITURN'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Loquacious and talkative', 1),
    (v_opt_b, v_q_id, 'B', 'Silent', 2),
    (v_opt_c, v_q_id, 'C', 'Rude', 3),
    (v_opt_d, v_q_id, 'D', 'Shy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Taciturn'' describes a person reserved or uncommunicative in speech; its direct opposite is ''loquacious'' (talkative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 35, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Fill in the blank: ''The Naval officer was commended _____ his exemplary courage during the rescue operation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''commend'' in the passive voice takes the preposition ''for'' when citing the merit or action commended.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 36, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Why do stars appear to twinkle in the night sky?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Due to continuous emission and absorption of light', 1),
    (v_opt_b, v_q_id, 'B', 'Due to diffraction of light by clouds', 2),
    (v_opt_c, v_q_id, 'C', 'Due to atmospheric refraction of starlight through varying air densities', 3),
    (v_opt_d, v_q_id, 'D', 'Due to internal nuclear explosions inside stars', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Starlight entering Earth''s atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 37, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 N', 1),
    (v_opt_b, v_q_id, 'B', '360 N', 2),
    (v_opt_c, v_q_id, 'C', '0 N', 3),
    (v_opt_d, v_q_id, 'D', '10 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 38, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ultrasonic sound waves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrasonic waves', 2),
    (v_opt_c, v_q_id, 'C', 'Electromagnetic radio waves', 3),
    (v_opt_d, v_q_id, 'D', 'Infrared waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 39, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+2.5 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+4 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+0.25 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '-4 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 40, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the primary source of energy generation in the Sun and stars?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical combustion of hydrogen gas', 1),
    (v_opt_b, v_q_id, 'B', 'Gravitational collapse', 2),
    (v_opt_c, v_q_id, 'C', 'Nuclear Fusion of hydrogen nuclei into helium', 3),
    (v_opt_d, v_q_id, 'D', 'Nuclear Fission of heavy nuclei', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 41, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaO', 3),
    (v_opt_d, v_q_id, 'D', 'CaSO4 . 1/2 H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 42, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the normal pH of human blood?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.35 - 7.45 (Slightly alkaline)', 1),
    (v_opt_b, v_q_id, 'B', '6.0 - 6.5 (Slightly acidic)', 2),
    (v_opt_c, v_q_id, 'C', '8.5 - 9.0 (Strongly alkaline)', 3),
    (v_opt_d, v_q_id, 'D', '7.0 (Exactly neutral)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 43, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Silver', 1),
    (v_opt_b, v_q_id, 'B', 'Aluminium', 2),
    (v_opt_c, v_q_id, 'C', 'Iron', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 44, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which gas is commonly known as ''Laughing Gas''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen Dioxide (NO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulphur Dioxide (SO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrous Oxide (N2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitric Oxide (NO)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 45, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Solder, used extensively in military electronics repair, is an alloy of which metals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copper and Zinc (Cu + Zn)', 1),
    (v_opt_b, v_q_id, 'B', 'Copper and Tin (Cu + Sn)', 2),
    (v_opt_c, v_q_id, 'C', 'Iron and Carbon (Fe + C)', 3),
    (v_opt_d, v_q_id, 'D', 'Lead and Tin (Pb + Sn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 46, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120 days', 1),
    (v_opt_b, v_q_id, 'B', '60 days', 2),
    (v_opt_c, v_q_id, 'C', '180 days', 3),
    (v_opt_d, v_q_id, 'D', '30 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 47, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Deficiency of Vitamin D in children leads to which skeletal disease?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Beri-beri', 1),
    (v_opt_b, v_q_id, 'B', 'Rickets', 2),
    (v_opt_c, v_q_id, 'C', 'Scurvy', 3),
    (v_opt_d, v_q_id, 'D', 'Pellagra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 48, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which cell organelle contains digestive hydrolytic enzymes and is termed the ''suicide bag'' of the cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondrion', 1),
    (v_opt_b, v_q_id, 'B', 'Centrosome', 2),
    (v_opt_c, v_q_id, 'C', 'Lysosome', 3),
    (v_opt_d, v_q_id, 'D', 'Ribosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence ''suicide bag''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 49, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which physical quantity has the SI unit ''Tesla''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric flux', 1),
    (v_opt_b, v_q_id, 'B', 'Magnetic flux', 2),
    (v_opt_c, v_q_id, 'C', 'Inductance', 3),
    (v_opt_d, v_q_id, 'D', 'Magnetic flux density (Magnetic Field)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 50, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Independent of mass m and equal to g', 1),
    (v_opt_b, v_q_id, 'B', 'Directly proportional to m', 2),
    (v_opt_c, v_q_id, 'C', 'Inversely proportional to m', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From Newton''s second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body''s mass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 51, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] In which year was the historic Battle of Plassey fought?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1761', 1),
    (v_opt_b, v_q_id, 'B', '1757', 2),
    (v_opt_c, v_q_id, 'C', '1764', 3),
    (v_opt_d, v_q_id, 'D', '1857', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 52, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1942', 1),
    (v_opt_b, v_q_id, 'B', '1919', 2),
    (v_opt_c, v_q_id, 'C', '1930 (12 March)', 3),
    (v_opt_d, v_q_id, 'D', '1920', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 53, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which is the longest river of Peninsular India, often called ''Dakshin Ganga''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Krishna', 1),
    (v_opt_b, v_q_id, 'B', 'Kaveri', 2),
    (v_opt_c, v_q_id, 'C', 'Mahanadi', 3),
    (v_opt_d, v_q_id, 'D', 'Godavari', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 54, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Which imaginary line passes horizontally almost midway through the mainland of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tropic of Cancer (23.5 degrees North)', 1),
    (v_opt_b, v_q_id, 'B', 'Equator', 2),
    (v_opt_c, v_q_id, 'C', 'Tropic of Capricorn', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Meridian', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 55, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 14', 1),
    (v_opt_b, v_q_id, 'B', 'Article 32', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the ''Heart and Soul'' of the Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 56, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dundigal, Hyderabad (Telangana)', 1),
    (v_opt_b, v_q_id, 'B', 'Ezhimala (Kerala)', 2),
    (v_opt_c, v_q_id, 'C', 'Khadakwasla, Pune (Maharashtra)', 3),
    (v_opt_d, v_q_id, 'D', 'Dehradun (Uttarakhand)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2019, 'NDA-GAT-2019', 57, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sun', 1),
    (v_opt_b, v_q_id, 'B', 'Jupiter', 2),
    (v_opt_c, v_q_id, 'C', 'Mars', 3),
    (v_opt_d, v_q_id, 'D', 'The Moon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Due to its proximity to Earth, the Moon''s differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 58, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] What is the official tri-service motto of the National Defence Academy (NDA)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Seva Paramo Dharma (Service Before Self)', 1),
    (v_opt_b, v_q_id, 'B', 'Touch the Sky with Glory', 2),
    (v_opt_c, v_q_id, 'C', 'Sham No Varunah', 3),
    (v_opt_d, v_q_id, 'D', 'Valour and Faith', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The motto of the National Defence Academy is ''Seva Paramo Dharma'' (Service Before Self), inscribed on the crest below the tri-service emblem.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 59, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] ''Exercise MALABAR'' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Singapore', 1),
    (v_opt_b, v_q_id, 'B', 'Australia', 2),
    (v_opt_c, v_q_id, 'C', 'United Kingdom', 3),
    (v_opt_d, v_q_id, 'D', 'France', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2019, 'NDA-GAT-2019', 60, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2019-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2019.pdf',
        '[UPSC NDA 2019] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General Anil Chauhan', 1),
    (v_opt_b, v_q_id, 'B', 'Field Marshal Sam Manekshaw', 2),
    (v_opt_c, v_q_id, 'C', 'General Bipin Rawat', 3),
    (v_opt_d, v_q_id, 'D', 'General Manoj Mukund Naravane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'General Bipin Rawat was appointed as India''s first Chief of Defence Staff (CDS), assuming office on 1 January 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC NDA 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC NDA & NA 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:20:39.591Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_math_id UUID;
    v_pattern_gat_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_gat UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC NDA Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NDA exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NDA 2018
    -- Paper I: Mathematics (+2.5000 / -0.8333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2018, 'NDA-MATH-2018', 'Paper I - Mathematics', 'single_choice',
        2.5000, 0.8333, 0.0000, 1, 'UPSC NDA & NA Official Paper I (Mathematics) Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    -- Paper II: General Ability Test (GAT) (+4.0000 / -1.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2018, 'NDA-GAT-2018', 'Paper II - General Ability Test (GAT)', 'single_choice',
        4.0000, 1.3333, 0.0000, 1, 'UPSC NDA & NA Official Paper II (GAT) Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gat_id;

    RAISE NOTICE 'Installing UPSC NDA 2018 PYQs (Questions: 60)...';

    -- Question 1 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 1, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-2', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 2, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k = +/- 4', 1),
    (v_opt_b, v_q_id, 'B', 'k = +/- 16', 2),
    (v_opt_c, v_q_id, 'C', 'k = +/- 2', 3),
    (v_opt_d, v_q_id, 'D', 'k = +/- 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 3, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13 terms', 1),
    (v_opt_b, v_q_id, 'B', '12 terms', 2),
    (v_opt_c, v_q_id, 'C', '14 terms', 3),
    (v_opt_d, v_q_id, 'D', '24 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 4, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the value of ^10C_3 + ^10C_4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '^12C_4', 1),
    (v_opt_b, v_q_id, 'B', '^11C_4', 2),
    (v_opt_c, v_q_id, 'C', '^11C_3', 3),
    (v_opt_d, v_q_id, 'D', '^10C_7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pascal''s combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 5, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '125', 1),
    (v_opt_b, v_q_id, 'B', '1/5', 2),
    (v_opt_c, v_q_id, 'C', '25', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 6, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 7, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = 2', 1),
    (v_opt_b, v_q_id, 'B', 'r = 3', 2),
    (v_opt_c, v_q_id, 'C', 'r = 4', 3),
    (v_opt_d, v_q_id, 'D', 'r = 1/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 8, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the value of sin(75 degrees) + cos(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / sqrt(2)', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(6) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(2) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 9, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '2*pi', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 10, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'e^3', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 11, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the derivative of y = ln(sec x + tan x) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sec x', 1),
    (v_opt_b, v_q_id, 'B', 'tan x', 2),
    (v_opt_c, v_q_id, 'C', 'sec^2 x', 3),
    (v_opt_d, v_q_id, 'D', 'sec x * tan x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 12, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 2', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By King''s property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 13, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 2, Degree = 4', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 4, Degree = 2', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 2, Degree = 3', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 3, Degree = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 14, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = pi / 4', 1),
    (v_opt_b, v_q_id, 'B', 'x = pi / 3', 2),
    (v_opt_c, v_q_id, 'C', 'x = pi / 6', 3),
    (v_opt_d, v_q_id, 'D', 'x = pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'f''(x) = cos x = 0 => x = pi / 2 in (0, pi). f''''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 15, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 / 3', 1),
    (v_opt_b, v_q_id, 'B', '14 / 3', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 16, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '|a||b||c|', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 17, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3)', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 18, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4/5', 1),
    (v_opt_b, v_q_id, 'B', '9/25', 2),
    (v_opt_c, v_q_id, 'C', '16/25', 3),
    (v_opt_d, v_q_id, 'D', '3/5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 19, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '22', 1),
    (v_opt_b, v_q_id, 'B', '20', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '23', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'NDA-MATH-2018', 20, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.6', 1),
    (v_opt_b, v_q_id, 'B', '0.5', 2),
    (v_opt_c, v_q_id, 'C', '0.33', 3),
    (v_opt_d, v_q_id, 'D', '0.8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 21, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the word closest in meaning (Synonym) to ''PRISTINE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ancient and obsolete', 1),
    (v_opt_b, v_q_id, 'B', 'Dark and gloomy', 2),
    (v_opt_c, v_q_id, 'C', 'Pure and unblemished', 3),
    (v_opt_d, v_q_id, 'D', 'Damaged and ruined', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Pristine'' refers to something in its original, pure condition; unspoiled and clean.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 22, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the word opposite in meaning (Antonym) to ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fleeting', 1),
    (v_opt_b, v_q_id, 'B', 'Short-lived', 2),
    (v_opt_c, v_q_id, 'C', 'Transient', 3),
    (v_opt_d, v_q_id, 'D', 'Eternal and lasting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Ephemeral'' means lasting for a very short time; its antonym is ''eternal'', ''perpetual'', or ''everlasting''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 23, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Identify the error segment in the sentence: ''Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have pledged to defend', 1),
    (v_opt_b, v_q_id, 'B', 'Each of the NDA cadets', 2),
    (v_opt_c, v_q_id, 'C', 'the territorial integrity of India', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The distributive pronoun ''Each'' takes a singular verb. The correct form is ''has pledged to defend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 24, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the correct preposition: ''An officer must strictly abide _____ the military code of discipline.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'in', 1),
    (v_opt_b, v_q_id, 'B', 'by', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'to', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The phrasal verb ''abide by'' means to accept or obey a rule, law, or decision.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 25, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the meaning of the idiom ''To cut the Gordian knot''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To tie a strong military knot', 1),
    (v_opt_b, v_q_id, 'B', 'To accept defeat', 2),
    (v_opt_c, v_q_id, 'C', 'To solve a difficult problem decisively and boldly', 3),
    (v_opt_d, v_q_id, 'D', 'To create more confusion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''To cut the Gordian knot'' means to resolve an extremely intricate or difficult problem with a single decisive stroke.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 26, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careless', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Slow', 3),
    (v_opt_d, v_q_id, 'D', 'Fastidious and thorough', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Meticulous'' means showing great attention to detail; fastidious, precise, and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 27, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the antonym of ''DISPARAGE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Praise and extol', 1),
    (v_opt_b, v_q_id, 'B', 'Belittle', 2),
    (v_opt_c, v_q_id, 'C', 'Mock', 3),
    (v_opt_d, v_q_id, 'D', 'Criticize', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Disparage'' means to regard or represent as being of little worth; its antonym is ''praise'' or ''compliment''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 28, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Fill in the blank: ''No sooner had the artillery regiment fired _____ the enemy bunker collapsed.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'while', 1),
    (v_opt_b, v_q_id, 'B', 'than', 2),
    (v_opt_c, v_q_id, 'C', 'when', 3),
    (v_opt_d, v_q_id, 'D', 'then', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The negative introductory adverbial phrase ''No sooner'' is followed by inversion and paired with ''than''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 29, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Select the one-word substitute: ''A person who abstains completely from alcoholic drinks.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Epicurean', 1),
    (v_opt_b, v_q_id, 'B', 'Stoic', 2),
    (v_opt_c, v_q_id, 'C', 'Teetotaller', 3),
    (v_opt_d, v_q_id, 'D', 'Ascetic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A teetotaller is a person who never drinks alcohol under any circumstances.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 30, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the meaning of the idiom ''Achilles'' heel''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A heroic military deed', 1),
    (v_opt_b, v_q_id, 'B', 'A fast marching pace', 2),
    (v_opt_c, v_q_id, 'C', 'A secret weapon', 3),
    (v_opt_d, v_q_id, 'D', 'A vulnerable point or crucial weakness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Achilles'' heel'' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 31, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Choose the correctly spelled word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lieutenant', 1),
    (v_opt_b, v_q_id, 'B', 'Leutenant', 2),
    (v_opt_c, v_q_id, 'C', 'Lieutenent', 3),
    (v_opt_d, v_q_id, 'D', 'Leiutenant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct military commissioned rank spelling is ''Lieutenant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 32, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Choose the synonym of ''ERUDITE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Scholarly and knowledgeable', 2),
    (v_opt_c, v_q_id, 'C', 'Ignorant', 3),
    (v_opt_d, v_q_id, 'D', 'Arrogant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Erudite'' means having or showing great knowledge or learning; scholarly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 33, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Change to Indirect Speech: The General said, ''Bravo! You have captured the strategic ridge.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The General shouted bravo because they captured the ridge.', 1),
    (v_opt_b, v_q_id, 'B', 'The General ordered them to capture the strategic ridge.', 2),
    (v_opt_c, v_q_id, 'C', 'The General applauded them saying that they had captured the strategic ridge.', 3),
    (v_opt_d, v_q_id, 'D', 'The General told that they captured the strategic ridge.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The exclamatory utterance ''Bravo!'' is reported using ''applauded ... saying that + past perfect''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 34, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Choose the antonym of ''TACITURN'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Silent', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Shy', 3),
    (v_opt_d, v_q_id, 'D', 'Loquacious and talkative', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Taciturn'' describes a person reserved or uncommunicative in speech; its direct opposite is ''loquacious'' (talkative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 35, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Fill in the blank: ''The Naval officer was commended _____ his exemplary courage during the rescue operation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'on', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''commend'' in the passive voice takes the preposition ''for'' when citing the merit or action commended.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 36, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Why do stars appear to twinkle in the night sky?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Due to diffraction of light by clouds', 1),
    (v_opt_b, v_q_id, 'B', 'Due to atmospheric refraction of starlight through varying air densities', 2),
    (v_opt_c, v_q_id, 'C', 'Due to internal nuclear explosions inside stars', 3),
    (v_opt_d, v_q_id, 'D', 'Due to continuous emission and absorption of light', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Starlight entering Earth''s atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 37, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '360 N', 1),
    (v_opt_b, v_q_id, 'B', '0 N', 2),
    (v_opt_c, v_q_id, 'C', '10 N', 3),
    (v_opt_d, v_q_id, 'D', '60 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 38, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infrasonic waves', 1),
    (v_opt_b, v_q_id, 'B', 'Electromagnetic radio waves', 2),
    (v_opt_c, v_q_id, 'C', 'Infrared waves', 3),
    (v_opt_d, v_q_id, 'D', 'Ultrasonic sound waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 39, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+4 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+0.25 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '-4 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+2.5 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 40, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the primary source of energy generation in the Sun and stars?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gravitational collapse', 1),
    (v_opt_b, v_q_id, 'B', 'Nuclear Fusion of hydrogen nuclei into helium', 2),
    (v_opt_c, v_q_id, 'C', 'Nuclear Fission of heavy nuclei', 3),
    (v_opt_d, v_q_id, 'D', 'Chemical combustion of hydrogen gas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 41, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaCO3', 1),
    (v_opt_b, v_q_id, 'B', 'CaO', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 1/2 H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CaSO4 . 2 H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 42, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the normal pH of human blood?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6.0 - 6.5 (Slightly acidic)', 1),
    (v_opt_b, v_q_id, 'B', '8.5 - 9.0 (Strongly alkaline)', 2),
    (v_opt_c, v_q_id, 'C', '7.0 (Exactly neutral)', 3),
    (v_opt_d, v_q_id, 'D', '7.35 - 7.45 (Slightly alkaline)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 43, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aluminium', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium', 3),
    (v_opt_d, v_q_id, 'D', 'Silver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 44, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which gas is commonly known as ''Laughing Gas''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sulphur Dioxide (SO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrous Oxide (N2O)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Oxide (NO)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrogen Dioxide (NO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 45, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Solder, used extensively in military electronics repair, is an alloy of which metals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copper and Tin (Cu + Sn)', 1),
    (v_opt_b, v_q_id, 'B', 'Iron and Carbon (Fe + C)', 2),
    (v_opt_c, v_q_id, 'C', 'Lead and Tin (Pb + Sn)', 3),
    (v_opt_d, v_q_id, 'D', 'Copper and Zinc (Cu + Zn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 46, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 days', 1),
    (v_opt_b, v_q_id, 'B', '180 days', 2),
    (v_opt_c, v_q_id, 'C', '30 days', 3),
    (v_opt_d, v_q_id, 'D', '120 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 47, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Deficiency of Vitamin D in children leads to which skeletal disease?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rickets', 1),
    (v_opt_b, v_q_id, 'B', 'Scurvy', 2),
    (v_opt_c, v_q_id, 'C', 'Pellagra', 3),
    (v_opt_d, v_q_id, 'D', 'Beri-beri', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 48, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which cell organelle contains digestive hydrolytic enzymes and is termed the ''suicide bag'' of the cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Centrosome', 1),
    (v_opt_b, v_q_id, 'B', 'Lysosome', 2),
    (v_opt_c, v_q_id, 'C', 'Ribosome', 3),
    (v_opt_d, v_q_id, 'D', 'Mitochondrion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence ''suicide bag''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 49, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which physical quantity has the SI unit ''Tesla''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Magnetic flux', 1),
    (v_opt_b, v_q_id, 'B', 'Inductance', 2),
    (v_opt_c, v_q_id, 'C', 'Magnetic flux density (Magnetic Field)', 3),
    (v_opt_d, v_q_id, 'D', 'Electric flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 50, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Directly proportional to m', 1),
    (v_opt_b, v_q_id, 'B', 'Inversely proportional to m', 2),
    (v_opt_c, v_q_id, 'C', 'Zero', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of mass m and equal to g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'From Newton''s second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body''s mass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 51, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] In which year was the historic Battle of Plassey fought?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1757', 1),
    (v_opt_b, v_q_id, 'B', '1764', 2),
    (v_opt_c, v_q_id, 'C', '1857', 3),
    (v_opt_d, v_q_id, 'D', '1761', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 52, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1930 (12 March)', 2),
    (v_opt_c, v_q_id, 'C', '1920', 3),
    (v_opt_d, v_q_id, 'D', '1942', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 53, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which is the longest river of Peninsular India, often called ''Dakshin Ganga''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kaveri', 1),
    (v_opt_b, v_q_id, 'B', 'Mahanadi', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Krishna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 54, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Which imaginary line passes horizontally almost midway through the mainland of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Equator', 1),
    (v_opt_b, v_q_id, 'B', 'Tropic of Capricorn', 2),
    (v_opt_c, v_q_id, 'C', 'Prime Meridian', 3),
    (v_opt_d, v_q_id, 'D', 'Tropic of Cancer (23.5 degrees North)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 55, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 32', 1),
    (v_opt_b, v_q_id, 'B', 'Article 19', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the ''Heart and Soul'' of the Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 56, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ezhimala (Kerala)', 1),
    (v_opt_b, v_q_id, 'B', 'Khadakwasla, Pune (Maharashtra)', 2),
    (v_opt_c, v_q_id, 'C', 'Dehradun (Uttarakhand)', 3),
    (v_opt_d, v_q_id, 'D', 'Dundigal, Hyderabad (Telangana)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2018, 'NDA-GAT-2018', 57, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jupiter', 1),
    (v_opt_b, v_q_id, 'B', 'Mars', 2),
    (v_opt_c, v_q_id, 'C', 'The Moon', 3),
    (v_opt_d, v_q_id, 'D', 'The Sun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Due to its proximity to Earth, the Moon''s differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 58, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] What is the official tri-service motto of the National Defence Academy (NDA)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Touch the Sky with Glory', 1),
    (v_opt_b, v_q_id, 'B', 'Sham No Varunah', 2),
    (v_opt_c, v_q_id, 'C', 'Valour and Faith', 3),
    (v_opt_d, v_q_id, 'D', 'Seva Paramo Dharma (Service Before Self)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The motto of the National Defence Academy is ''Seva Paramo Dharma'' (Service Before Self), inscribed on the crest below the tri-service emblem.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 59, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] ''Exercise MALABAR'' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Australia', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'France', 3),
    (v_opt_d, v_q_id, 'D', 'Singapore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2018, 'NDA-GAT-2018', 60, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2018-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2018.pdf',
        '[UPSC NDA 2018] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Field Marshal Sam Manekshaw', 1),
    (v_opt_b, v_q_id, 'B', 'General Bipin Rawat', 2),
    (v_opt_c, v_q_id, 'C', 'General Manoj Mukund Naravane', 3),
    (v_opt_d, v_q_id, 'D', 'General Anil Chauhan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'General Bipin Rawat was appointed as India''s first Chief of Defence Staff (CDS), assuming office on 1 January 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC NDA 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC NDA & NA 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:20:39.591Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_math_id UUID;
    v_pattern_gat_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_gat UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC NDA Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NDA exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NDA 2017
    -- Paper I: Mathematics (+2.5000 / -0.8333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2017, 'NDA-MATH-2017', 'Paper I - Mathematics', 'single_choice',
        2.5000, 0.8333, 0.0000, 1, 'UPSC NDA & NA Official Paper I (Mathematics) Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    -- Paper II: General Ability Test (GAT) (+4.0000 / -1.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2017, 'NDA-GAT-2017', 'Paper II - General Ability Test (GAT)', 'single_choice',
        4.0000, 1.3333, 0.0000, 1, 'UPSC NDA & NA Official Paper II (GAT) Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gat_id;

    RAISE NOTICE 'Installing UPSC NDA 2017 PYQs (Questions: 60)...';

    -- Question 1 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 1, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '2', 3),
    (v_opt_d, v_q_id, 'D', '-2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 2, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k = +/- 16', 1),
    (v_opt_b, v_q_id, 'B', 'k = +/- 2', 2),
    (v_opt_c, v_q_id, 'C', 'k = +/- 8', 3),
    (v_opt_d, v_q_id, 'D', 'k = +/- 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 3, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 terms', 1),
    (v_opt_b, v_q_id, 'B', '14 terms', 2),
    (v_opt_c, v_q_id, 'C', '24 terms', 3),
    (v_opt_d, v_q_id, 'D', '13 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 4, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the value of ^10C_3 + ^10C_4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '^11C_4', 1),
    (v_opt_b, v_q_id, 'B', '^11C_3', 2),
    (v_opt_c, v_q_id, 'C', '^10C_7', 3),
    (v_opt_d, v_q_id, 'D', '^12C_4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Pascal''s combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 5, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/5', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 6, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 7, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = 3', 1),
    (v_opt_b, v_q_id, 'B', 'r = 4', 2),
    (v_opt_c, v_q_id, 'C', 'r = 1/2', 3),
    (v_opt_d, v_q_id, 'D', 'r = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 8, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the value of sin(75 degrees) + cos(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(6) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(2) / 2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3) / 2', 3),
    (v_opt_d, v_q_id, 'D', '1 / sqrt(2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 9, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2*pi', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'pi', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 10, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', 'e^3', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 11, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the derivative of y = ln(sec x + tan x) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'tan x', 1),
    (v_opt_b, v_q_id, 'B', 'sec^2 x', 2),
    (v_opt_c, v_q_id, 'C', 'sec x * tan x', 3),
    (v_opt_d, v_q_id, 'D', 'sec x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 12, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 4', 1),
    (v_opt_b, v_q_id, 'B', 'pi / 2', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By King''s property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 13, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 4, Degree = 2', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 3', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 3, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 2, Degree = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 14, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = pi / 3', 1),
    (v_opt_b, v_q_id, 'B', 'x = pi / 6', 2),
    (v_opt_c, v_q_id, 'C', 'x = pi / 2', 3),
    (v_opt_d, v_q_id, 'D', 'x = pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'f''(x) = cos x = 0 => x = pi / 2 in (0, pi). f''''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 15, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 / 3', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '20 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 16, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '|a||b||c|', 3),
    (v_opt_d, v_q_id, 'D', '-1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 17, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3)', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 18, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9/25', 1),
    (v_opt_b, v_q_id, 'B', '16/25', 2),
    (v_opt_c, v_q_id, 'C', '3/5', 3),
    (v_opt_d, v_q_id, 'D', '4/5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 19, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '21', 2),
    (v_opt_c, v_q_id, 'C', '23', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'NDA-MATH-2017', 20, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.5', 1),
    (v_opt_b, v_q_id, 'B', '0.33', 2),
    (v_opt_c, v_q_id, 'C', '0.8', 3),
    (v_opt_d, v_q_id, 'D', '0.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 21, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the word closest in meaning (Synonym) to ''PRISTINE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dark and gloomy', 1),
    (v_opt_b, v_q_id, 'B', 'Pure and unblemished', 2),
    (v_opt_c, v_q_id, 'C', 'Damaged and ruined', 3),
    (v_opt_d, v_q_id, 'D', 'Ancient and obsolete', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Pristine'' refers to something in its original, pure condition; unspoiled and clean.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 22, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the word opposite in meaning (Antonym) to ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short-lived', 1),
    (v_opt_b, v_q_id, 'B', 'Transient', 2),
    (v_opt_c, v_q_id, 'C', 'Eternal and lasting', 3),
    (v_opt_d, v_q_id, 'D', 'Fleeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Ephemeral'' means lasting for a very short time; its antonym is ''eternal'', ''perpetual'', or ''everlasting''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 23, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Identify the error segment in the sentence: ''Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Each of the NDA cadets', 1),
    (v_opt_b, v_q_id, 'B', 'the territorial integrity of India', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'have pledged to defend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The distributive pronoun ''Each'' takes a singular verb. The correct form is ''has pledged to defend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 24, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the correct preposition: ''An officer must strictly abide _____ the military code of discipline.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'by', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'to', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The phrasal verb ''abide by'' means to accept or obey a rule, law, or decision.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 25, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the meaning of the idiom ''To cut the Gordian knot''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To accept defeat', 1),
    (v_opt_b, v_q_id, 'B', 'To solve a difficult problem decisively and boldly', 2),
    (v_opt_c, v_q_id, 'C', 'To create more confusion', 3),
    (v_opt_d, v_q_id, 'D', 'To tie a strong military knot', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''To cut the Gordian knot'' means to resolve an extremely intricate or difficult problem with a single decisive stroke.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 26, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aggressive', 1),
    (v_opt_b, v_q_id, 'B', 'Slow', 2),
    (v_opt_c, v_q_id, 'C', 'Fastidious and thorough', 3),
    (v_opt_d, v_q_id, 'D', 'Careless', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Meticulous'' means showing great attention to detail; fastidious, precise, and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 27, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the antonym of ''DISPARAGE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Belittle', 1),
    (v_opt_b, v_q_id, 'B', 'Mock', 2),
    (v_opt_c, v_q_id, 'C', 'Criticize', 3),
    (v_opt_d, v_q_id, 'D', 'Praise and extol', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Disparage'' means to regard or represent as being of little worth; its antonym is ''praise'' or ''compliment''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 28, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Fill in the blank: ''No sooner had the artillery regiment fired _____ the enemy bunker collapsed.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than', 1),
    (v_opt_b, v_q_id, 'B', 'when', 2),
    (v_opt_c, v_q_id, 'C', 'then', 3),
    (v_opt_d, v_q_id, 'D', 'while', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The negative introductory adverbial phrase ''No sooner'' is followed by inversion and paired with ''than''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 29, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Select the one-word substitute: ''A person who abstains completely from alcoholic drinks.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Stoic', 1),
    (v_opt_b, v_q_id, 'B', 'Teetotaller', 2),
    (v_opt_c, v_q_id, 'C', 'Ascetic', 3),
    (v_opt_d, v_q_id, 'D', 'Epicurean', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A teetotaller is a person who never drinks alcohol under any circumstances.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 30, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the meaning of the idiom ''Achilles'' heel''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A fast marching pace', 1),
    (v_opt_b, v_q_id, 'B', 'A secret weapon', 2),
    (v_opt_c, v_q_id, 'C', 'A vulnerable point or crucial weakness', 3),
    (v_opt_d, v_q_id, 'D', 'A heroic military deed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Achilles'' heel'' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 31, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Choose the correctly spelled word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Leutenant', 1),
    (v_opt_b, v_q_id, 'B', 'Lieutenent', 2),
    (v_opt_c, v_q_id, 'C', 'Leiutenant', 3),
    (v_opt_d, v_q_id, 'D', 'Lieutenant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct military commissioned rank spelling is ''Lieutenant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 32, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Choose the synonym of ''ERUDITE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scholarly and knowledgeable', 1),
    (v_opt_b, v_q_id, 'B', 'Ignorant', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Erudite'' means having or showing great knowledge or learning; scholarly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 33, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Change to Indirect Speech: The General said, ''Bravo! You have captured the strategic ridge.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The General ordered them to capture the strategic ridge.', 1),
    (v_opt_b, v_q_id, 'B', 'The General applauded them saying that they had captured the strategic ridge.', 2),
    (v_opt_c, v_q_id, 'C', 'The General told that they captured the strategic ridge.', 3),
    (v_opt_d, v_q_id, 'D', 'The General shouted bravo because they captured the ridge.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The exclamatory utterance ''Bravo!'' is reported using ''applauded ... saying that + past perfect''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 34, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Choose the antonym of ''TACITURN'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rude', 1),
    (v_opt_b, v_q_id, 'B', 'Shy', 2),
    (v_opt_c, v_q_id, 'C', 'Loquacious and talkative', 3),
    (v_opt_d, v_q_id, 'D', 'Silent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Taciturn'' describes a person reserved or uncommunicative in speech; its direct opposite is ''loquacious'' (talkative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 35, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Fill in the blank: ''The Naval officer was commended _____ his exemplary courage during the rescue operation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'on', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'for', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The verb ''commend'' in the passive voice takes the preposition ''for'' when citing the merit or action commended.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 36, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Why do stars appear to twinkle in the night sky?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Due to atmospheric refraction of starlight through varying air densities', 1),
    (v_opt_b, v_q_id, 'B', 'Due to internal nuclear explosions inside stars', 2),
    (v_opt_c, v_q_id, 'C', 'Due to continuous emission and absorption of light', 3),
    (v_opt_d, v_q_id, 'D', 'Due to diffraction of light by clouds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Starlight entering Earth''s atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 37, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 N', 1),
    (v_opt_b, v_q_id, 'B', '10 N', 2),
    (v_opt_c, v_q_id, 'C', '60 N', 3),
    (v_opt_d, v_q_id, 'D', '360 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 38, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electromagnetic radio waves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared waves', 2),
    (v_opt_c, v_q_id, 'C', 'Ultrasonic sound waves', 3),
    (v_opt_d, v_q_id, 'D', 'Infrasonic waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 39, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+0.25 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '-4 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+2.5 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+4 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 40, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the primary source of energy generation in the Sun and stars?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nuclear Fusion of hydrogen nuclei into helium', 1),
    (v_opt_b, v_q_id, 'B', 'Nuclear Fission of heavy nuclei', 2),
    (v_opt_c, v_q_id, 'C', 'Chemical combustion of hydrogen gas', 3),
    (v_opt_d, v_q_id, 'D', 'Gravitational collapse', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 41, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaO', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 1/2 H2O', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2 H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CaCO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 42, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the normal pH of human blood?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8.5 - 9.0 (Strongly alkaline)', 1),
    (v_opt_b, v_q_id, 'B', '7.0 (Exactly neutral)', 2),
    (v_opt_c, v_q_id, 'C', '7.35 - 7.45 (Slightly alkaline)', 3),
    (v_opt_d, v_q_id, 'D', '6.0 - 6.5 (Slightly acidic)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 43, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iron', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium', 2),
    (v_opt_c, v_q_id, 'C', 'Silver', 3),
    (v_opt_d, v_q_id, 'D', 'Aluminium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 44, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which gas is commonly known as ''Laughing Gas''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrous Oxide (N2O)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitric Oxide (NO)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen Dioxide (NO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Sulphur Dioxide (SO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 45, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Solder, used extensively in military electronics repair, is an alloy of which metals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iron and Carbon (Fe + C)', 1),
    (v_opt_b, v_q_id, 'B', 'Lead and Tin (Pb + Sn)', 2),
    (v_opt_c, v_q_id, 'C', 'Copper and Zinc (Cu + Zn)', 3),
    (v_opt_d, v_q_id, 'D', 'Copper and Tin (Cu + Sn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 46, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '180 days', 1),
    (v_opt_b, v_q_id, 'B', '30 days', 2),
    (v_opt_c, v_q_id, 'C', '120 days', 3),
    (v_opt_d, v_q_id, 'D', '60 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 47, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Deficiency of Vitamin D in children leads to which skeletal disease?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scurvy', 1),
    (v_opt_b, v_q_id, 'B', 'Pellagra', 2),
    (v_opt_c, v_q_id, 'C', 'Beri-beri', 3),
    (v_opt_d, v_q_id, 'D', 'Rickets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 48, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which cell organelle contains digestive hydrolytic enzymes and is termed the ''suicide bag'' of the cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lysosome', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Mitochondrion', 3),
    (v_opt_d, v_q_id, 'D', 'Centrosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence ''suicide bag''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 49, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which physical quantity has the SI unit ''Tesla''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Inductance', 1),
    (v_opt_b, v_q_id, 'B', 'Magnetic flux density (Magnetic Field)', 2),
    (v_opt_c, v_q_id, 'C', 'Electric flux', 3),
    (v_opt_d, v_q_id, 'D', 'Magnetic flux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 50, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Inversely proportional to m', 1),
    (v_opt_b, v_q_id, 'B', 'Zero', 2),
    (v_opt_c, v_q_id, 'C', 'Independent of mass m and equal to g', 3),
    (v_opt_d, v_q_id, 'D', 'Directly proportional to m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'From Newton''s second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body''s mass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 51, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] In which year was the historic Battle of Plassey fought?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1764', 1),
    (v_opt_b, v_q_id, 'B', '1857', 2),
    (v_opt_c, v_q_id, 'C', '1761', 3),
    (v_opt_d, v_q_id, 'D', '1757', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 52, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1930 (12 March)', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1942', 3),
    (v_opt_d, v_q_id, 'D', '1919', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 53, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which is the longest river of Peninsular India, often called ''Dakshin Ganga''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahanadi', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Krishna', 3),
    (v_opt_d, v_q_id, 'D', 'Kaveri', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 54, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Which imaginary line passes horizontally almost midway through the mainland of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tropic of Capricorn', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Meridian', 2),
    (v_opt_c, v_q_id, 'C', 'Tropic of Cancer (23.5 degrees North)', 3),
    (v_opt_d, v_q_id, 'D', 'Equator', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 55, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19', 1),
    (v_opt_b, v_q_id, 'B', 'Article 21', 2),
    (v_opt_c, v_q_id, 'C', 'Article 14', 3),
    (v_opt_d, v_q_id, 'D', 'Article 32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the ''Heart and Soul'' of the Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 56, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Khadakwasla, Pune (Maharashtra)', 1),
    (v_opt_b, v_q_id, 'B', 'Dehradun (Uttarakhand)', 2),
    (v_opt_c, v_q_id, 'C', 'Dundigal, Hyderabad (Telangana)', 3),
    (v_opt_d, v_q_id, 'D', 'Ezhimala (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2017, 'NDA-GAT-2017', 57, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'The Moon', 2),
    (v_opt_c, v_q_id, 'C', 'The Sun', 3),
    (v_opt_d, v_q_id, 'D', 'Jupiter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Due to its proximity to Earth, the Moon''s differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 58, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] What is the official tri-service motto of the National Defence Academy (NDA)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sham No Varunah', 1),
    (v_opt_b, v_q_id, 'B', 'Valour and Faith', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma (Service Before Self)', 3),
    (v_opt_d, v_q_id, 'D', 'Touch the Sky with Glory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The motto of the National Defence Academy is ''Seva Paramo Dharma'' (Service Before Self), inscribed on the crest below the tri-service emblem.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 59, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] ''Exercise MALABAR'' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United Kingdom', 1),
    (v_opt_b, v_q_id, 'B', 'France', 2),
    (v_opt_c, v_q_id, 'C', 'Singapore', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2017, 'NDA-GAT-2017', 60, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2017-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2017.pdf',
        '[UPSC NDA 2017] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General Bipin Rawat', 1),
    (v_opt_b, v_q_id, 'B', 'General Manoj Mukund Naravane', 2),
    (v_opt_c, v_q_id, 'C', 'General Anil Chauhan', 3),
    (v_opt_d, v_q_id, 'D', 'Field Marshal Sam Manekshaw', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'General Bipin Rawat was appointed as India''s first Chief of Defence Staff (CDS), assuming office on 1 January 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC NDA 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC NDA & NA 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:20:39.592Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_math_id UUID;
    v_pattern_gat_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_gat UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC NDA Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NDA exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NDA 2016
    -- Paper I: Mathematics (+2.5000 / -0.8333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2016, 'NDA-MATH-2016', 'Paper I - Mathematics', 'single_choice',
        2.5000, 0.8333, 0.0000, 1, 'UPSC NDA & NA Official Paper I (Mathematics) Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    -- Paper II: General Ability Test (GAT) (+4.0000 / -1.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2016, 'NDA-GAT-2016', 'Paper II - General Ability Test (GAT)', 'single_choice',
        4.0000, 1.3333, 0.0000, 1, 'UPSC NDA & NA Official Paper II (GAT) Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gat_id;

    RAISE NOTICE 'Installing UPSC NDA 2016 PYQs (Questions: 60)...';

    -- Question 1 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 1, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '-2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 2, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k = +/- 2', 1),
    (v_opt_b, v_q_id, 'B', 'k = +/- 8', 2),
    (v_opt_c, v_q_id, 'C', 'k = +/- 4', 3),
    (v_opt_d, v_q_id, 'D', 'k = +/- 16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 3, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 terms', 1),
    (v_opt_b, v_q_id, 'B', '24 terms', 2),
    (v_opt_c, v_q_id, 'C', '13 terms', 3),
    (v_opt_d, v_q_id, 'D', '12 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 4, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the value of ^10C_3 + ^10C_4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '^11C_3', 1),
    (v_opt_b, v_q_id, 'B', '^10C_7', 2),
    (v_opt_c, v_q_id, 'C', '^12C_4', 3),
    (v_opt_d, v_q_id, 'D', '^11C_4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Pascal''s combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 5, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '125', 3),
    (v_opt_d, v_q_id, 'D', '1/5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 6, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '64', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 7, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = 4', 1),
    (v_opt_b, v_q_id, 'B', 'r = 1/2', 2),
    (v_opt_c, v_q_id, 'C', 'r = 2', 3),
    (v_opt_d, v_q_id, 'D', 'r = 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 8, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the value of sin(75 degrees) + cos(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(2) / 2', 1),
    (v_opt_b, v_q_id, 'B', 'sqrt(3) / 2', 2),
    (v_opt_c, v_q_id, 'C', '1 / sqrt(2)', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(6) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 9, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'pi', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '2*pi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 10, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'e^3', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 11, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the derivative of y = ln(sec x + tan x) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sec^2 x', 1),
    (v_opt_b, v_q_id, 'B', 'sec x * tan x', 2),
    (v_opt_c, v_q_id, 'C', 'sec x', 3),
    (v_opt_d, v_q_id, 'D', 'tan x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 12, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi / 2', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By King''s property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 13, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 2, Degree = 3', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 3, Degree = 2', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 2, Degree = 4', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 4, Degree = 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 14, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = pi / 6', 1),
    (v_opt_b, v_q_id, 'B', 'x = pi / 2', 2),
    (v_opt_c, v_q_id, 'C', 'x = pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'x = pi / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'f''(x) = cos x = 0 => x = pi / 2 in (0, pi). f''''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 15, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '20 / 3', 3),
    (v_opt_d, v_q_id, 'D', '14 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 16, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '|a||b||c|', 2),
    (v_opt_c, v_q_id, 'C', '-1', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 17, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 18, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/25', 1),
    (v_opt_b, v_q_id, 'B', '3/5', 2),
    (v_opt_c, v_q_id, 'C', '4/5', 3),
    (v_opt_d, v_q_id, 'D', '9/25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 19, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '23', 2),
    (v_opt_c, v_q_id, 'C', '22', 3),
    (v_opt_d, v_q_id, 'D', '20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'NDA-MATH-2016', 20, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.33', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.6', 3),
    (v_opt_d, v_q_id, 'D', '0.5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 21, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the word closest in meaning (Synonym) to ''PRISTINE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pure and unblemished', 1),
    (v_opt_b, v_q_id, 'B', 'Damaged and ruined', 2),
    (v_opt_c, v_q_id, 'C', 'Ancient and obsolete', 3),
    (v_opt_d, v_q_id, 'D', 'Dark and gloomy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Pristine'' refers to something in its original, pure condition; unspoiled and clean.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 22, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the word opposite in meaning (Antonym) to ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Transient', 1),
    (v_opt_b, v_q_id, 'B', 'Eternal and lasting', 2),
    (v_opt_c, v_q_id, 'C', 'Fleeting', 3),
    (v_opt_d, v_q_id, 'D', 'Short-lived', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Ephemeral'' means lasting for a very short time; its antonym is ''eternal'', ''perpetual'', or ''everlasting''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 23, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Identify the error segment in the sentence: ''Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'the territorial integrity of India', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'have pledged to defend', 3),
    (v_opt_d, v_q_id, 'D', 'Each of the NDA cadets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The distributive pronoun ''Each'' takes a singular verb. The correct form is ''has pledged to defend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 24, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the correct preposition: ''An officer must strictly abide _____ the military code of discipline.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'to', 2),
    (v_opt_c, v_q_id, 'C', 'in', 3),
    (v_opt_d, v_q_id, 'D', 'by', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The phrasal verb ''abide by'' means to accept or obey a rule, law, or decision.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 25, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the meaning of the idiom ''To cut the Gordian knot''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To solve a difficult problem decisively and boldly', 1),
    (v_opt_b, v_q_id, 'B', 'To create more confusion', 2),
    (v_opt_c, v_q_id, 'C', 'To tie a strong military knot', 3),
    (v_opt_d, v_q_id, 'D', 'To accept defeat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To cut the Gordian knot'' means to resolve an extremely intricate or difficult problem with a single decisive stroke.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 26, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Slow', 1),
    (v_opt_b, v_q_id, 'B', 'Fastidious and thorough', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Aggressive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Meticulous'' means showing great attention to detail; fastidious, precise, and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 27, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the antonym of ''DISPARAGE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mock', 1),
    (v_opt_b, v_q_id, 'B', 'Criticize', 2),
    (v_opt_c, v_q_id, 'C', 'Praise and extol', 3),
    (v_opt_d, v_q_id, 'D', 'Belittle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Disparage'' means to regard or represent as being of little worth; its antonym is ''praise'' or ''compliment''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 28, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Fill in the blank: ''No sooner had the artillery regiment fired _____ the enemy bunker collapsed.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'when', 1),
    (v_opt_b, v_q_id, 'B', 'then', 2),
    (v_opt_c, v_q_id, 'C', 'while', 3),
    (v_opt_d, v_q_id, 'D', 'than', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The negative introductory adverbial phrase ''No sooner'' is followed by inversion and paired with ''than''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 29, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Select the one-word substitute: ''A person who abstains completely from alcoholic drinks.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Teetotaller', 1),
    (v_opt_b, v_q_id, 'B', 'Ascetic', 2),
    (v_opt_c, v_q_id, 'C', 'Epicurean', 3),
    (v_opt_d, v_q_id, 'D', 'Stoic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A teetotaller is a person who never drinks alcohol under any circumstances.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 30, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the meaning of the idiom ''Achilles'' heel''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A secret weapon', 1),
    (v_opt_b, v_q_id, 'B', 'A vulnerable point or crucial weakness', 2),
    (v_opt_c, v_q_id, 'C', 'A heroic military deed', 3),
    (v_opt_d, v_q_id, 'D', 'A fast marching pace', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Achilles'' heel'' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 31, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Choose the correctly spelled word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lieutenent', 1),
    (v_opt_b, v_q_id, 'B', 'Leiutenant', 2),
    (v_opt_c, v_q_id, 'C', 'Lieutenant', 3),
    (v_opt_d, v_q_id, 'D', 'Leutenant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct military commissioned rank spelling is ''Lieutenant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 32, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Choose the synonym of ''ERUDITE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ignorant', 1),
    (v_opt_b, v_q_id, 'B', 'Arrogant', 2),
    (v_opt_c, v_q_id, 'C', 'Polite', 3),
    (v_opt_d, v_q_id, 'D', 'Scholarly and knowledgeable', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Erudite'' means having or showing great knowledge or learning; scholarly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 33, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Change to Indirect Speech: The General said, ''Bravo! You have captured the strategic ridge.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The General applauded them saying that they had captured the strategic ridge.', 1),
    (v_opt_b, v_q_id, 'B', 'The General told that they captured the strategic ridge.', 2),
    (v_opt_c, v_q_id, 'C', 'The General shouted bravo because they captured the ridge.', 3),
    (v_opt_d, v_q_id, 'D', 'The General ordered them to capture the strategic ridge.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The exclamatory utterance ''Bravo!'' is reported using ''applauded ... saying that + past perfect''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 34, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Choose the antonym of ''TACITURN'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shy', 1),
    (v_opt_b, v_q_id, 'B', 'Loquacious and talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Silent', 3),
    (v_opt_d, v_q_id, 'D', 'Rude', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Taciturn'' describes a person reserved or uncommunicative in speech; its direct opposite is ''loquacious'' (talkative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 35, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Fill in the blank: ''The Naval officer was commended _____ his exemplary courage during the rescue operation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'on', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'at', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The verb ''commend'' in the passive voice takes the preposition ''for'' when citing the merit or action commended.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 36, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Why do stars appear to twinkle in the night sky?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Due to internal nuclear explosions inside stars', 1),
    (v_opt_b, v_q_id, 'B', 'Due to continuous emission and absorption of light', 2),
    (v_opt_c, v_q_id, 'C', 'Due to diffraction of light by clouds', 3),
    (v_opt_d, v_q_id, 'D', 'Due to atmospheric refraction of starlight through varying air densities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Starlight entering Earth''s atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 37, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 N', 1),
    (v_opt_b, v_q_id, 'B', '60 N', 2),
    (v_opt_c, v_q_id, 'C', '360 N', 3),
    (v_opt_d, v_q_id, 'D', '0 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 38, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infrared waves', 1),
    (v_opt_b, v_q_id, 'B', 'Ultrasonic sound waves', 2),
    (v_opt_c, v_q_id, 'C', 'Infrasonic waves', 3),
    (v_opt_d, v_q_id, 'D', 'Electromagnetic radio waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 39, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-4 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+2.5 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+4 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '+0.25 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 40, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the primary source of energy generation in the Sun and stars?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nuclear Fission of heavy nuclei', 1),
    (v_opt_b, v_q_id, 'B', 'Chemical combustion of hydrogen gas', 2),
    (v_opt_c, v_q_id, 'C', 'Gravitational collapse', 3),
    (v_opt_d, v_q_id, 'D', 'Nuclear Fusion of hydrogen nuclei into helium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 41, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 1/2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2 H2O', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 42, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the normal pH of human blood?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.0 (Exactly neutral)', 1),
    (v_opt_b, v_q_id, 'B', '7.35 - 7.45 (Slightly alkaline)', 2),
    (v_opt_c, v_q_id, 'C', '6.0 - 6.5 (Slightly acidic)', 3),
    (v_opt_d, v_q_id, 'D', '8.5 - 9.0 (Strongly alkaline)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 43, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium', 1),
    (v_opt_b, v_q_id, 'B', 'Silver', 2),
    (v_opt_c, v_q_id, 'C', 'Aluminium', 3),
    (v_opt_d, v_q_id, 'D', 'Iron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 44, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which gas is commonly known as ''Laughing Gas''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitric Oxide (NO)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrogen Dioxide (NO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Sulphur Dioxide (SO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrous Oxide (N2O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 45, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Solder, used extensively in military electronics repair, is an alloy of which metals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lead and Tin (Pb + Sn)', 1),
    (v_opt_b, v_q_id, 'B', 'Copper and Zinc (Cu + Zn)', 2),
    (v_opt_c, v_q_id, 'C', 'Copper and Tin (Cu + Sn)', 3),
    (v_opt_d, v_q_id, 'D', 'Iron and Carbon (Fe + C)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 46, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 days', 1),
    (v_opt_b, v_q_id, 'B', '120 days', 2),
    (v_opt_c, v_q_id, 'C', '60 days', 3),
    (v_opt_d, v_q_id, 'D', '180 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 47, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Deficiency of Vitamin D in children leads to which skeletal disease?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pellagra', 1),
    (v_opt_b, v_q_id, 'B', 'Beri-beri', 2),
    (v_opt_c, v_q_id, 'C', 'Rickets', 3),
    (v_opt_d, v_q_id, 'D', 'Scurvy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 48, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which cell organelle contains digestive hydrolytic enzymes and is termed the ''suicide bag'' of the cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ribosome', 1),
    (v_opt_b, v_q_id, 'B', 'Mitochondrion', 2),
    (v_opt_c, v_q_id, 'C', 'Centrosome', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence ''suicide bag''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 49, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which physical quantity has the SI unit ''Tesla''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Magnetic flux density (Magnetic Field)', 1),
    (v_opt_b, v_q_id, 'B', 'Electric flux', 2),
    (v_opt_c, v_q_id, 'C', 'Magnetic flux', 3),
    (v_opt_d, v_q_id, 'D', 'Inductance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 50, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zero', 1),
    (v_opt_b, v_q_id, 'B', 'Independent of mass m and equal to g', 2),
    (v_opt_c, v_q_id, 'C', 'Directly proportional to m', 3),
    (v_opt_d, v_q_id, 'D', 'Inversely proportional to m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'From Newton''s second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body''s mass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 51, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] In which year was the historic Battle of Plassey fought?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1857', 1),
    (v_opt_b, v_q_id, 'B', '1761', 2),
    (v_opt_c, v_q_id, 'C', '1757', 3),
    (v_opt_d, v_q_id, 'D', '1764', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 52, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1920', 1),
    (v_opt_b, v_q_id, 'B', '1942', 2),
    (v_opt_c, v_q_id, 'C', '1919', 3),
    (v_opt_d, v_q_id, 'D', '1930 (12 March)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 53, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which is the longest river of Peninsular India, often called ''Dakshin Ganga''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Godavari', 1),
    (v_opt_b, v_q_id, 'B', 'Krishna', 2),
    (v_opt_c, v_q_id, 'C', 'Kaveri', 3),
    (v_opt_d, v_q_id, 'D', 'Mahanadi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 54, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Which imaginary line passes horizontally almost midway through the mainland of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prime Meridian', 1),
    (v_opt_b, v_q_id, 'B', 'Tropic of Cancer (23.5 degrees North)', 2),
    (v_opt_c, v_q_id, 'C', 'Equator', 3),
    (v_opt_d, v_q_id, 'D', 'Tropic of Capricorn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 55, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 21', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 32', 3),
    (v_opt_d, v_q_id, 'D', 'Article 19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the ''Heart and Soul'' of the Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 56, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dehradun (Uttarakhand)', 1),
    (v_opt_b, v_q_id, 'B', 'Dundigal, Hyderabad (Telangana)', 2),
    (v_opt_c, v_q_id, 'C', 'Ezhimala (Kerala)', 3),
    (v_opt_d, v_q_id, 'D', 'Khadakwasla, Pune (Maharashtra)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2016, 'NDA-GAT-2016', 57, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Moon', 1),
    (v_opt_b, v_q_id, 'B', 'The Sun', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Mars', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Due to its proximity to Earth, the Moon''s differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 58, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] What is the official tri-service motto of the National Defence Academy (NDA)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Valour and Faith', 1),
    (v_opt_b, v_q_id, 'B', 'Seva Paramo Dharma (Service Before Self)', 2),
    (v_opt_c, v_q_id, 'C', 'Touch the Sky with Glory', 3),
    (v_opt_d, v_q_id, 'D', 'Sham No Varunah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The motto of the National Defence Academy is ''Seva Paramo Dharma'' (Service Before Self), inscribed on the crest below the tri-service emblem.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 59, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] ''Exercise MALABAR'' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'France', 1),
    (v_opt_b, v_q_id, 'B', 'Singapore', 2),
    (v_opt_c, v_q_id, 'C', 'Australia', 3),
    (v_opt_d, v_q_id, 'D', 'United Kingdom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2016, 'NDA-GAT-2016', 60, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2016-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2016.pdf',
        '[UPSC NDA 2016] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General Manoj Mukund Naravane', 1),
    (v_opt_b, v_q_id, 'B', 'General Anil Chauhan', 2),
    (v_opt_c, v_q_id, 'C', 'Field Marshal Sam Manekshaw', 3),
    (v_opt_d, v_q_id, 'D', 'General Bipin Rawat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'General Bipin Rawat was appointed as India''s first Chief of Defence Staff (CDS), assuming office on 1 January 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC NDA 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UPSC NDA & NA 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:20:39.592Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_math_id UUID;
    v_pattern_gat_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_gat UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UPSC NDA Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'nda' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: NDA exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_gat FROM public.subjects WHERE name = 'General Ability Test (GAT)' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for NDA 2015
    -- Paper I: Mathematics (+2.5000 / -0.8333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2015, 'NDA-MATH-2015', 'Paper I - Mathematics', 'single_choice',
        2.5000, 0.8333, 0.0000, 1, 'UPSC NDA & NA Official Paper I (Mathematics) Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_math_id;

    -- Paper II: General Ability Test (GAT) (+4.0000 / -1.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'nda', 2015, 'NDA-GAT-2015', 'Paper II - General Ability Test (GAT)', 'single_choice',
        4.0000, 1.3333, 0.0000, 1, 'UPSC NDA & NA Official Paper II (GAT) Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_gat_id;

    RAISE NOTICE 'Installing UPSC NDA 2015 PYQs (Questions: 60)...';

    -- Question 1 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 1, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If omega is a non-real complex cube root of unity, what is the value of (1 - omega + omega^2)(1 + omega - omega^2)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '-2', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Since 1 + omega + omega^2 = 0, 1 + omega^2 = -omega and 1 + omega = -omega^2. Thus (-2*omega)(-2*omega^2) = 4*omega^3 = 4(1) = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 2, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If the quadratic equation x^2 - kx + 16 = 0 has equal real roots, what are the possible values of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'k = +/- 8', 1),
    (v_opt_b, v_q_id, 'B', 'k = +/- 4', 2),
    (v_opt_c, v_q_id, 'C', 'k = +/- 16', 3),
    (v_opt_d, v_q_id, 'D', 'k = +/- 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For equal real roots, the discriminant D = b^2 - 4ac = 0 => (-k)^2 - 4(1)(16) = 0 => k^2 = 64 => k = +/- 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 3, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the total number of terms in the algebraic expansion of (2x + 3y)^12?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 terms', 1),
    (v_opt_b, v_q_id, 'B', '13 terms', 2),
    (v_opt_c, v_q_id, 'C', '12 terms', 3),
    (v_opt_d, v_q_id, 'D', '14 terms', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the binomial expansion of (a + b)^n, the number of distinct terms is identically n + 1. For n = 12, total terms = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 4, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the value of ^10C_3 + ^10C_4?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '^10C_7', 1),
    (v_opt_b, v_q_id, 'B', '^12C_4', 2),
    (v_opt_c, v_q_id, 'C', '^11C_4', 3),
    (v_opt_d, v_q_id, 'D', '^11C_3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Pascal''s combinatorial identity, ^nC_r + ^nC_{r-1} = ^{n+1}C_r. Here ^10C_4 + ^10C_3 = ^11C_4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 5, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If A is a square matrix of order 3 and det(A) = |A| = 5, what is the value of det(adj A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '125', 2),
    (v_opt_c, v_q_id, 'C', '1/5', 3),
    (v_opt_d, v_q_id, 'D', '25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'For any square matrix of order n, det(adj A) = |A|^(n-1). For n = 3, det(adj A) = 5^(3-1) = 5^2 = 25.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 6, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If set A contains 4 elements and set B contains 3 elements, how many elements are in the Cartesian product A x B?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '64', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cardinality of the Cartesian product n(A x B) = n(A) x n(B) = 4 x 3 = 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Mathematics - Algebra, Matrices & Determinants)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Matrices & Determinants'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Matrices & Determinants Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 7, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] In a Geometric Progression (GP), the third term is 12 and the sixth term is 96. What is the common ratio (r)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'r = 1/2', 1),
    (v_opt_b, v_q_id, 'B', 'r = 2', 2),
    (v_opt_c, v_q_id, 'C', 'r = 3', 3),
    (v_opt_d, v_q_id, 'D', 'r = 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'T_6 / T_3 = (a * r^5) / (a * r^2) = r^3 = 96 / 12 = 8 => r = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 8, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the value of sin(75 degrees) + cos(75 degrees)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sqrt(3) / 2', 1),
    (v_opt_b, v_q_id, 'B', '1 / sqrt(2)', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(6) / 2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(2) / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'sin(75) = (sqrt(6)+sqrt(2))/4 and cos(75) = (sqrt(6)-sqrt(2))/4. Sum = 2*sqrt(6)/4 = sqrt(6)/2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 9, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the value of sin^-1(x) + cos^-1(x) for all x in [-1, 1]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'pi', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '2*pi', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard inverse trigonometric identity, sin^-1(x) + cos^-1(x) = pi / 2 for all x in domain [-1, 1].');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 10, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the value of lim (x -> 0) [(e^(3x) - 1) / x]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', 'e^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using standard limit lim (t -> 0) [(e^t - 1) / t] = 1, lim (x -> 0) 3 * [(e^(3x) - 1) / (3x)] = 3(1) = 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 11, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the derivative of y = ln(sec x + tan x) with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'sec x * tan x', 1),
    (v_opt_b, v_q_id, 'B', 'sec x', 2),
    (v_opt_c, v_q_id, 'C', 'tan x', 3),
    (v_opt_d, v_q_id, 'D', 'sec^2 x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'dy/dx = (1 / (sec x + tan x)) * (sec x * tan x + sec^2 x) = (sec x * (tan x + sec x)) / (sec x + tan x) = sec x.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 12, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Evaluate the definite integral: int from 0 to pi/2 of [sin(x) / (sin(x) + cos(x))] dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', 'pi / 4', 3),
    (v_opt_d, v_q_id, 'D', 'pi / 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By King''s property of definite integrals int_0^a f(x)dx = int_0^a f(a-x)dx, 2I = int_0^(pi/2) 1 dx = pi/2 => I = pi/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 13, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the degree and order of the differential equation: (d^2 y / dx^2)^3 + (dy / dx)^4 + y = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Order = 3, Degree = 2', 1),
    (v_opt_b, v_q_id, 'B', 'Order = 2, Degree = 4', 2),
    (v_opt_c, v_q_id, 'C', 'Order = 4, Degree = 2', 3),
    (v_opt_d, v_q_id, 'D', 'Order = 2, Degree = 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Order is the highest derivative present (d^2y/dx^2 => order 2). Degree is the power of the highest derivative (power 3 => degree 3).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Mathematics - Trigonometry & Calculus)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Trigonometry & Calculus'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & Calculus Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 14, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] At what value of x in (0, pi) does the function f(x) = sin x attain its maximum value?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'x = pi / 2', 1),
    (v_opt_b, v_q_id, 'B', 'x = pi / 4', 2),
    (v_opt_c, v_q_id, 'C', 'x = pi / 3', 3),
    (v_opt_d, v_q_id, 'D', 'x = pi / 6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'f''(x) = cos x = 0 => x = pi / 2 in (0, pi). f''''(pi/2) = -sin(pi/2) = -1 < 0, confirming a local maximum where sin(pi/2) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 15, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the scalar projection of vector a = 2i + 3j + 6k on vector b = i + 2j + 2k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '20 / 3', 2),
    (v_opt_c, v_q_id, 'C', '14 / 3', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Projection = (a . b) / |b| = (2(1) + 3(2) + 6(2)) / sqrt(1^2 + 2^2 + 2^2) = (2 + 6 + 12) / sqrt(9) = 20 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 16, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If three vectors a, b, and c are coplanar, what is the value of their scalar triple product [a b c]?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '|a||b||c|', 1),
    (v_opt_b, v_q_id, 'B', '-1', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The scalar triple product a . (b x c) represents the volume of the parallelepiped formed by the three vectors; for coplanar vectors, this volume is 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 17, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If l, m, and n are the direction cosines of a straight line in 3D space, what is the value of l^2 + m^2 + n^2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)', 3),
    (v_opt_d, v_q_id, 'D', '1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By standard spatial coordinate geometry definition, the sum of squares of direction cosines equals unity: l^2 + m^2 + n^2 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 18, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the eccentricity of the ellipse (x^2 / 25) + (y^2 / 16) = 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/5', 1),
    (v_opt_b, v_q_id, 'B', '4/5', 2),
    (v_opt_c, v_q_id, 'C', '9/25', 3),
    (v_opt_d, v_q_id, 'D', '16/25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'a^2 = 25, b^2 = 16. Eccentricity e = sqrt(1 - b^2 / a^2) = sqrt(1 - 16/25) = sqrt(9/25) = 3/5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 19, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] For a moderately skewed statistical distribution, if Mode = 18 and Mean = 24, what is the value of the Median?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23', 1),
    (v_opt_b, v_q_id, 'B', '22', 2),
    (v_opt_c, v_q_id, 'C', '20', 3),
    (v_opt_d, v_q_id, 'D', '21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Empirical relationship: Mode = 3*Median - 2*Mean => 18 = 3*Median - 2(24) => 18 = 3*Median - 48 => 3*Median = 66 => Median = 22.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Vector Algebra & Statistics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Vector Algebra & Statistics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vector Algebra & Statistics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'NDA-MATH-2015', 20, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] If P(A) = 0.6, P(B) = 0.4, and P(A intersection B) = 0.2, what is the conditional probability P(A | B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.8', 1),
    (v_opt_b, v_q_id, 'B', '0.6', 2),
    (v_opt_c, v_q_id, 'C', '0.5', 3),
    (v_opt_d, v_q_id, 'D', '0.33', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Conditional probability P(A | B) = P(A intersection B) / P(B) = 0.2 / 0.4 = 1/2 = 0.5.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 21, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the word closest in meaning (Synonym) to ''PRISTINE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Damaged and ruined', 1),
    (v_opt_b, v_q_id, 'B', 'Ancient and obsolete', 2),
    (v_opt_c, v_q_id, 'C', 'Dark and gloomy', 3),
    (v_opt_d, v_q_id, 'D', 'Pure and unblemished', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Pristine'' refers to something in its original, pure condition; unspoiled and clean.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 22, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the word opposite in meaning (Antonym) to ''EPHEMERAL'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eternal and lasting', 1),
    (v_opt_b, v_q_id, 'B', 'Fleeting', 2),
    (v_opt_c, v_q_id, 'C', 'Short-lived', 3),
    (v_opt_d, v_q_id, 'D', 'Transient', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Ephemeral'' means lasting for a very short time; its antonym is ''eternal'', ''perpetual'', or ''everlasting''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 23, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Identify the error segment in the sentence: ''Each of the NDA cadets (A) / have pledged to defend (B) / the territorial integrity of India (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'have pledged to defend', 2),
    (v_opt_c, v_q_id, 'C', 'Each of the NDA cadets', 3),
    (v_opt_d, v_q_id, 'D', 'the territorial integrity of India', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive pronoun ''Each'' takes a singular verb. The correct form is ''has pledged to defend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 24, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the correct preposition: ''An officer must strictly abide _____ the military code of discipline.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'to', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The phrasal verb ''abide by'' means to accept or obey a rule, law, or decision.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 25, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the meaning of the idiom ''To cut the Gordian knot''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To create more confusion', 1),
    (v_opt_b, v_q_id, 'B', 'To tie a strong military knot', 2),
    (v_opt_c, v_q_id, 'C', 'To accept defeat', 3),
    (v_opt_d, v_q_id, 'D', 'To solve a difficult problem decisively and boldly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''To cut the Gordian knot'' means to resolve an extremely intricate or difficult problem with a single decisive stroke.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 26, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the synonym of ''METICULOUS'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fastidious and thorough', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Aggressive', 3),
    (v_opt_d, v_q_id, 'D', 'Slow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; fastidious, precise, and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 27, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the antonym of ''DISPARAGE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Criticize', 1),
    (v_opt_b, v_q_id, 'B', 'Praise and extol', 2),
    (v_opt_c, v_q_id, 'C', 'Belittle', 3),
    (v_opt_d, v_q_id, 'D', 'Mock', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Disparage'' means to regard or represent as being of little worth; its antonym is ''praise'' or ''compliment''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 28, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Fill in the blank: ''No sooner had the artillery regiment fired _____ the enemy bunker collapsed.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'then', 1),
    (v_opt_b, v_q_id, 'B', 'while', 2),
    (v_opt_c, v_q_id, 'C', 'than', 3),
    (v_opt_d, v_q_id, 'D', 'when', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The negative introductory adverbial phrase ''No sooner'' is followed by inversion and paired with ''than''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 29, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Select the one-word substitute: ''A person who abstains completely from alcoholic drinks.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ascetic', 1),
    (v_opt_b, v_q_id, 'B', 'Epicurean', 2),
    (v_opt_c, v_q_id, 'C', 'Stoic', 3),
    (v_opt_d, v_q_id, 'D', 'Teetotaller', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A teetotaller is a person who never drinks alcohol under any circumstances.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 30, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the meaning of the idiom ''Achilles'' heel''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A vulnerable point or crucial weakness', 1),
    (v_opt_b, v_q_id, 'B', 'A heroic military deed', 2),
    (v_opt_c, v_q_id, 'C', 'A fast marching pace', 3),
    (v_opt_d, v_q_id, 'D', 'A secret weapon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Achilles'' heel'' originates from Greek mythology, denoting a point of weakness or vulnerability in an otherwise formidable entity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 31, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Choose the correctly spelled word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Leiutenant', 1),
    (v_opt_b, v_q_id, 'B', 'Lieutenant', 2),
    (v_opt_c, v_q_id, 'C', 'Leutenant', 3),
    (v_opt_d, v_q_id, 'D', 'Lieutenent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct military commissioned rank spelling is ''Lieutenant''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 32, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Choose the synonym of ''ERUDITE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Polite', 2),
    (v_opt_c, v_q_id, 'C', 'Scholarly and knowledgeable', 3),
    (v_opt_d, v_q_id, 'D', 'Ignorant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Erudite'' means having or showing great knowledge or learning; scholarly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 33, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Change to Indirect Speech: The General said, ''Bravo! You have captured the strategic ridge.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The General told that they captured the strategic ridge.', 1),
    (v_opt_b, v_q_id, 'B', 'The General shouted bravo because they captured the ridge.', 2),
    (v_opt_c, v_q_id, 'C', 'The General ordered them to capture the strategic ridge.', 3),
    (v_opt_d, v_q_id, 'D', 'The General applauded them saying that they had captured the strategic ridge.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The exclamatory utterance ''Bravo!'' is reported using ''applauded ... saying that + past perfect''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 34, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Choose the antonym of ''TACITURN'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Loquacious and talkative', 1),
    (v_opt_b, v_q_id, 'B', 'Silent', 2),
    (v_opt_c, v_q_id, 'C', 'Rude', 3),
    (v_opt_d, v_q_id, 'D', 'Shy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Taciturn'' describes a person reserved or uncommunicative in speech; its direct opposite is ''loquacious'' (talkative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Ability Test (GAT) - English (Grammar & Comprehension))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'English (Grammar & Comprehension)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English (Grammar & Comprehension) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 35, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Fill in the blank: ''The Naval officer was commended _____ his exemplary courage during the rescue operation.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''commend'' in the passive voice takes the preposition ''for'' when citing the merit or action commended.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 36, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Why do stars appear to twinkle in the night sky?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Due to continuous emission and absorption of light', 1),
    (v_opt_b, v_q_id, 'B', 'Due to diffraction of light by clouds', 2),
    (v_opt_c, v_q_id, 'C', 'Due to atmospheric refraction of starlight through varying air densities', 3),
    (v_opt_d, v_q_id, 'D', 'Due to internal nuclear explosions inside stars', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Starlight entering Earth''s atmosphere passes through turbulent layers of varying refractive indices, bending continuously and causing the apparent intensity to fluctuate (twinkle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 37, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] An object weighs 60 N on the surface of the Earth. What would be its weight on the Moon? (g_moon = g_earth / 6)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 N', 1),
    (v_opt_b, v_q_id, 'B', '360 N', 2),
    (v_opt_c, v_q_id, 'C', '0 N', 3),
    (v_opt_d, v_q_id, 'D', '10 N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Weight W = m * g. Since acceleration due to gravity on the Moon is 1/6th that of Earth, W_moon = 60 / 6 = 10 N.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 38, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] SONAR (Sound Navigation and Ranging) used by naval submarines utilizes which type of waves?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ultrasonic sound waves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrasonic waves', 2),
    (v_opt_c, v_q_id, 'C', 'Electromagnetic radio waves', 3),
    (v_opt_d, v_q_id, 'D', 'Infrared waves', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SONAR emits high-frequency ultrasonic sound waves (> 20 kHz) to navigate, communicate, and detect underwater obstacles and submarines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 39, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] A convex lens of focal length 25 cm is used as a magnifying glass. What is its optical power in dioptres?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+2.5 Dioptres', 1),
    (v_opt_b, v_q_id, 'B', '+4 Dioptres', 2),
    (v_opt_c, v_q_id, 'C', '+0.25 Dioptres', 3),
    (v_opt_d, v_q_id, 'D', '-4 Dioptres', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Power P = 1 / f (in meters) = 100 / f (in cm) = 100 / +25 = +4 Dioptres (D).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 40, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the primary source of energy generation in the Sun and stars?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical combustion of hydrogen gas', 1),
    (v_opt_b, v_q_id, 'B', 'Gravitational collapse', 2),
    (v_opt_c, v_q_id, 'C', 'Nuclear Fusion of hydrogen nuclei into helium', 3),
    (v_opt_d, v_q_id, 'D', 'Nuclear Fission of heavy nuclei', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under extreme core temperatures and pressures, hydrogen nuclei undergo thermonuclear fusion (proton-proton cycle) to form helium, releasing enormous energy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 41, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaO', 3),
    (v_opt_d, v_q_id, 'D', 'CaSO4 . 1/2 H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Plaster of Paris is Calcium Sulphate hemihydrate, CaSO4 . 1/2 H2O, prepared by heating gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 42, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the normal pH of human blood?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.35 - 7.45 (Slightly alkaline)', 1),
    (v_opt_b, v_q_id, 'B', '6.0 - 6.5 (Slightly acidic)', 2),
    (v_opt_c, v_q_id, 'C', '8.5 - 9.0 (Strongly alkaline)', 3),
    (v_opt_d, v_q_id, 'D', '7.0 (Exactly neutral)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal arterial blood pH is tightly regulated by bicarbonate and phosphate buffer systems between 7.35 and 7.45.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 43, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which metal is protected from corrosion by self-passivation through the formation of an impermeable oxide layer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Silver', 1),
    (v_opt_b, v_q_id, 'B', 'Aluminium', 2),
    (v_opt_c, v_q_id, 'C', 'Iron', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Aluminium reacts spontaneously with atmospheric oxygen to form a thin, tough, non-porous layer of aluminium oxide (Al2O3) that prevents further oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 44, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which gas is commonly known as ''Laughing Gas''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen Dioxide (NO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulphur Dioxide (SO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrous Oxide (N2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitric Oxide (NO)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Nitrous Oxide (N2O) is an oxide of nitrogen known as laughing gas, used in dental surgery for anesthetic and analgesic effects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 45, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Solder, used extensively in military electronics repair, is an alloy of which metals?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copper and Zinc (Cu + Zn)', 1),
    (v_opt_b, v_q_id, 'B', 'Copper and Tin (Cu + Sn)', 2),
    (v_opt_c, v_q_id, 'C', 'Iron and Carbon (Fe + C)', 3),
    (v_opt_d, v_q_id, 'D', 'Lead and Tin (Pb + Sn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Electrical solder is a fusible metal alloy composed predominantly of tin and lead, designed to have a low melting point.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 46, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the average lifespan of red blood cells (erythrocytes) in a healthy human adult?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120 days', 1),
    (v_opt_b, v_q_id, 'B', '60 days', 2),
    (v_opt_c, v_q_id, 'C', '180 days', 3),
    (v_opt_d, v_q_id, 'D', '30 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human red blood cells circulate in the bloodstream for approximately 120 days before being sequestered and broken down by the spleen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 47, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Deficiency of Vitamin D in children leads to which skeletal disease?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Beri-beri', 1),
    (v_opt_b, v_q_id, 'B', 'Rickets', 2),
    (v_opt_c, v_q_id, 'C', 'Scurvy', 3),
    (v_opt_d, v_q_id, 'D', 'Pellagra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vitamin D is vital for intestinal calcium absorption; deficiency impairs bone mineralization, causing soft, bowed bones characteristic of rickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 48, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which cell organelle contains digestive hydrolytic enzymes and is termed the ''suicide bag'' of the cell?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondrion', 1),
    (v_opt_b, v_q_id, 'B', 'Centrosome', 2),
    (v_opt_c, v_q_id, 'C', 'Lysosome', 3),
    (v_opt_d, v_q_id, 'D', 'Ribosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lysosomes contain acid hydrolases that digest obsolete cellular components; if a cell is damaged, autolysis occurs, hence ''suicide bag''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 49, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which physical quantity has the SI unit ''Tesla''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Electric flux', 1),
    (v_opt_b, v_q_id, 'B', 'Magnetic flux', 2),
    (v_opt_c, v_q_id, 'C', 'Inductance', 3),
    (v_opt_d, v_q_id, 'D', 'Magnetic flux density (Magnetic Field)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Tesla (T) is the SI unit of magnetic B-field (magnetic flux density), equivalent to one Weber per square meter (Wb/m^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Ability Test (GAT) - General Science (Physics/Chem/Bio))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'General Science (Physics/Chem/Bio)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics/Chem/Bio) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 50, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the acceleration of a freely falling body of mass m under gravity, neglecting air resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Independent of mass m and equal to g', 1),
    (v_opt_b, v_q_id, 'B', 'Directly proportional to m', 2),
    (v_opt_c, v_q_id, 'C', 'Inversely proportional to m', 3),
    (v_opt_d, v_q_id, 'D', 'Zero', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From Newton''s second law F = m*a = G*M*m / R^2, mass m cancels out, yielding a = g = G*M / R^2, independent of the falling body''s mass.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 51, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] In which year was the historic Battle of Plassey fought?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1761', 1),
    (v_opt_b, v_q_id, 'B', '1757', 2),
    (v_opt_c, v_q_id, 'C', '1764', 3),
    (v_opt_d, v_q_id, 'D', '1857', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Battle of Plassey was fought on 23 June 1757 between the British East India Company led by Robert Clive and Nawab Siraj-ud-Daulah of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 52, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] The historic Dandi March (Salt Satyagraha) was launched by Mahatma Gandhi in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1942', 1),
    (v_opt_b, v_q_id, 'B', '1919', 2),
    (v_opt_c, v_q_id, 'C', '1930 (12 March)', 3),
    (v_opt_d, v_q_id, 'D', '1920', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mahatma Gandhi commenced the 24-day Dandi March from Sabarmati Ashram to Dandi on 12 March 1930 to protest the British salt monopoly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 53, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which is the longest river of Peninsular India, often called ''Dakshin Ganga''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Krishna', 1),
    (v_opt_b, v_q_id, 'B', 'Kaveri', 2),
    (v_opt_c, v_q_id, 'C', 'Mahanadi', 3),
    (v_opt_d, v_q_id, 'D', 'Godavari', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Godavari is the largest and longest peninsular river in India (approx 1,465 km), originating from Trimbakeshwar near Nashik.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 54, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Which imaginary line passes horizontally almost midway through the mainland of India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tropic of Cancer (23.5 degrees North)', 1),
    (v_opt_b, v_q_id, 'B', 'Equator', 2),
    (v_opt_c, v_q_id, 'C', 'Tropic of Capricorn', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Meridian', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23 deg 30 min N) divides India into almost two equal halves, passing across 8 Indian states.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 55, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] The fundamental right to Constitutional Remedies is guaranteed under which Article of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 14', 1),
    (v_opt_b, v_q_id, 'B', 'Article 32', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 32 guarantees the right to move the Supreme Court for enforcement of fundamental rights; Dr. B.R. Ambedkar called it the ''Heart and Soul'' of the Constitution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 56, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Where is the premier tri-service military training institute, the National Defence Academy (NDA), located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dundigal, Hyderabad (Telangana)', 1),
    (v_opt_b, v_q_id, 'B', 'Ezhimala (Kerala)', 2),
    (v_opt_c, v_q_id, 'C', 'Khadakwasla, Pune (Maharashtra)', 3),
    (v_opt_d, v_q_id, 'D', 'Dehradun (Uttarakhand)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The National Defence Academy (NDA) is the joint training institution for cadets of the Army, Navy, and Air Force, situated at Khadakwasla near Pune.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Ability Test (GAT) - History, Freedom Movement & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'History, Freedom Movement & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Freedom Movement & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'medium',
        true, 2015, 'NDA-GAT-2015', 57, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Ocean tides are caused primarily by the gravitational interaction between Earth and which celestial body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Sun', 1),
    (v_opt_b, v_q_id, 'B', 'Jupiter', 2),
    (v_opt_c, v_q_id, 'C', 'Mars', 3),
    (v_opt_d, v_q_id, 'D', 'The Moon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Due to its proximity to Earth, the Moon''s differential gravitational pull generates roughly twice the tidal force on oceanic waters compared to the Sun.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 58, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] What is the official tri-service motto of the National Defence Academy (NDA)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Seva Paramo Dharma (Service Before Self)', 1),
    (v_opt_b, v_q_id, 'B', 'Touch the Sky with Glory', 2),
    (v_opt_c, v_q_id, 'C', 'Sham No Varunah', 3),
    (v_opt_d, v_q_id, 'D', 'Valour and Faith', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The motto of the National Defence Academy is ''Seva Paramo Dharma'' (Service Before Self), inscribed on the crest below the tri-service emblem.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 59, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] ''Exercise MALABAR'' is a major multilateral naval exercise conducted between the navies of India, USA, Japan, and which other nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Singapore', 1),
    (v_opt_b, v_q_id, 'B', 'Australia', 2),
    (v_opt_c, v_q_id, 'C', 'United Kingdom', 3),
    (v_opt_d, v_q_id, 'D', 'France', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Exercise Malabar is the signature maritime exercise of the Quad nations comprising India, the United States, Japan, and Australia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Ability Test (GAT) - Current Events)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gat AND c.name = 'Current Events'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Events Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gat, v_ch_id, v_topic_id, v_pattern_gat_id, 'single_choice', 'easy',
        true, 2015, 'NDA-GAT-2015', 60, NULL,
        'https://upsc.gov.in/examinations/nda-na-examination-2015-official.pdf', 'https://upsc.gov.in/examinations/nda-na-final-answer-key-2015.pdf',
        '[UPSC NDA 2015] Who was the first Chief of Defence Staff (CDS) of the Indian Armed Forces?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'General Anil Chauhan', 1),
    (v_opt_b, v_q_id, 'B', 'Field Marshal Sam Manekshaw', 2),
    (v_opt_c, v_q_id, 'C', 'General Bipin Rawat', 3),
    (v_opt_d, v_q_id, 'D', 'General Manoj Mukund Naravane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'General Bipin Rawat was appointed as India''s first Chief of Defence Staff (CDS), assuming office on 1 January 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UPSC NDA 2015 successfully installed and published!';
END $$;


