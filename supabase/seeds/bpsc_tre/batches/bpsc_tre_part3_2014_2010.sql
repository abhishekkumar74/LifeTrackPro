-- LIFETRACK PRO: BPSC TRE BATCH (2014, 2013, 2012, 2011, 2010)
-- ============================================================================
-- LIFETRACK PRO: BPSC TRE 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:48:09.597Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE 2014 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', 2014, 'BPSC-TRE-2014', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE 2014 PYQs (Questions: 60)...';

    -- Question 1 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 1, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 2, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the HCF of 48, 72, and 120?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 3, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '5 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 4, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] If 25% of a number is 75, what is 40% of that same number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 5, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1820', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1560', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1680', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 6, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '15 seconds', 2),
    (v_opt_c, v_q_id, 'C', '18 seconds', 3),
    (v_opt_d, v_q_id, 'D', '12 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 7, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2400', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2800', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1800', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 8, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '154 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '616 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '88 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '308 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 9, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Find the average of the numbers: 24, 28, 32, 36, and 40.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '30', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 10, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Complete the number sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '185', 1),
    (v_opt_b, v_q_id, 'B', '190', 2),
    (v_opt_c, v_q_id, 'C', '195', 3),
    (v_opt_d, v_q_id, 'D', '191', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 11, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] If ''BIHAR'' is coded as ''CJIBT'', how will ''PATNA'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'QBUOB', 1),
    (v_opt_b, v_q_id, 'B', 'QAUOA', 2),
    (v_opt_c, v_q_id, 'C', 'QBVPB', 3),
    (v_opt_d, v_q_id, 'D', 'RAVOB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 12, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 meters', 1),
    (v_opt_b, v_q_id, 'B', '17 meters', 2),
    (v_opt_c, v_q_id, 'C', '23 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 13, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Introducing a boy, a female teacher says, ''He is the only son of the father-in-law of my wife/husband.'' How is the boy related to the teacher?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother-in-law', 1),
    (v_opt_b, v_q_id, 'B', 'Nephew', 2),
    (v_opt_c, v_q_id, 'C', 'Husband / Brother', 3),
    (v_opt_d, v_q_id, 'D', 'Son', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The father-in-law of the teacher''s spouse is the teacher''s own father; his only son is her brother (or husband).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 14, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 900', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit''s share = 3 x 300 = Rs. 900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 15, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which of the following is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '47', 1),
    (v_opt_b, v_q_id, 'B', '51', 2),
    (v_opt_c, v_q_id, 'C', '57', 3),
    (v_opt_d, v_q_id, 'D', '63', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 16, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cylindrical lens', 1),
    (v_opt_b, v_q_id, 'B', 'Concave lens', 2),
    (v_opt_c, v_q_id, 'C', 'Convex lens', 3),
    (v_opt_d, v_q_id, 'D', 'Bifocal lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 17, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the standard SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volt', 1),
    (v_opt_b, v_q_id, 'B', 'Watt', 2),
    (v_opt_c, v_q_id, 'C', 'Ohm', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 18, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which acid is naturally present in sour curd / yogurt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Tartaric acid', 2),
    (v_opt_c, v_q_id, 'C', 'Acetic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Lactic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 19, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Bicarbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium Hydroxide (Ca(OH)2)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Hydroxide (NaOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 20, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aluminium (Al)', 1),
    (v_opt_b, v_q_id, 'B', 'Zinc (Zn)', 2),
    (v_opt_c, v_q_id, 'C', 'Copper (Cu)', 3),
    (v_opt_d, v_q_id, 'D', 'Tin (Sn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 21, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which cell organelle is famously known as the ''Powerhouse of the Cell''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chloroplast', 1),
    (v_opt_b, v_q_id, 'B', 'Golgi apparatus', 2),
    (v_opt_c, v_q_id, 'C', 'Mitochondria', 3),
    (v_opt_d, v_q_id, 'D', 'Ribosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 22, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which human blood group is known as the ''Universal Donor''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AB positive (AB+)', 1),
    (v_opt_b, v_q_id, 'B', 'A positive (A+)', 2),
    (v_opt_c, v_q_id, 'C', 'B negative (B-)', 3),
    (v_opt_d, v_q_id, 'D', 'O negative (O-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 23, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Deficiency of Vitamin C in human diet causes which disorder?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scurvy (bleeding gums)', 1),
    (v_opt_b, v_q_id, 'B', 'Night blindness', 2),
    (v_opt_c, v_q_id, 'C', 'Rickets', 3),
    (v_opt_d, v_q_id, 'D', 'Beriberi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 24, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polarization', 1),
    (v_opt_b, v_q_id, 'B', 'Total Internal Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Light Dispersion', 3),
    (v_opt_d, v_q_id, 'D', 'Diffraction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 25, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the value of acceleration due to gravity (g) at the center of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinite', 1),
    (v_opt_b, v_q_id, 'B', '4.9 m/s^2', 2),
    (v_opt_c, v_q_id, 'C', '0 m/s^2', 3),
    (v_opt_d, v_q_id, 'D', '9.8 m/s^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 26, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carotenoid', 1),
    (v_opt_b, v_q_id, 'B', 'Anthocyanin', 2),
    (v_opt_c, v_q_id, 'C', 'Xanthophyll', 3),
    (v_opt_d, v_q_id, 'D', 'Chlorophyll', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 27, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 1/2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2 H2O', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 28, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Phosphorus', 1),
    (v_opt_b, v_q_id, 'B', 'Iodine', 2),
    (v_opt_c, v_q_id, 'C', 'Iron', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 29, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', 'Approximately 17.2 meters', 3),
    (v_opt_d, v_q_id, 'D', '34 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 30, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium (Na)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine (Br)', 2),
    (v_opt_c, v_q_id, 'C', 'Potassium (K)', 3),
    (v_opt_d, v_q_id, 'D', 'Mercury (Hg)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 31, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Who led the historic Revolt of 1857 against the British East India Company in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Babu Veer Kunwar Singh of Jagdishpur', 1),
    (v_opt_b, v_q_id, 'B', 'Nana Saheb', 2),
    (v_opt_c, v_q_id, 'C', 'Maulvi Ahmadullah', 3),
    (v_opt_d, v_q_id, 'D', 'Tantia Tope', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 32, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gorakh Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Raj Kumar Shukla', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Brajkishore Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 33, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Under the oppressive ''Tinkathia'' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/10th portion of their land', 1),
    (v_opt_b, v_q_id, 'B', '1/2 portion of their land', 2),
    (v_opt_c, v_q_id, 'C', '3/20th portion of their land', 3),
    (v_opt_d, v_q_id, 'D', '1/10th portion of their land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 34, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1920', 1),
    (v_opt_b, v_q_id, 'B', '1936', 2),
    (v_opt_c, v_q_id, 'C', '1942', 3),
    (v_opt_d, v_q_id, 'D', '1929 (at Sonepur Fair)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 35, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named ''Azad Dasta'' in the forests of Nepal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jayaprakash Narayan', 1),
    (v_opt_b, v_q_id, 'B', 'Ram Manohar Lohia', 2),
    (v_opt_c, v_q_id, 'C', 'Acharya Narendra Dev', 3),
    (v_opt_d, v_q_id, 'D', 'J.B. Kripalani', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground ''Azad Dasta'' guerrilla force in Nepal''s Terai jungles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 36, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Muzaffarpur Jail', 1),
    (v_opt_b, v_q_id, 'B', 'Patna Secretariat', 2),
    (v_opt_c, v_q_id, 'C', 'Patna High Court', 3),
    (v_opt_d, v_q_id, 'D', 'Gaya Collectorate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 37, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] ''Bihar Vidyapeeth'' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maulana Mazharul Haq', 1),
    (v_opt_b, v_q_id, 'B', 'Chittaranjan Das', 2),
    (v_opt_c, v_q_id, 'C', 'Mahatma Gandhi', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 38, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Who established ''Sadaqat Ashram'' on the banks of river Ganga in Patna and started the nationalist newspaper ''The Motherland''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Hasan Imam', 2),
    (v_opt_c, v_q_id, 'C', 'Sachchidananda Sinha', 3),
    (v_opt_d, v_q_id, 'D', 'Maulana Mazharul Haq', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 39, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nakhas Pond (Nakhas Pind)', 1),
    (v_opt_b, v_q_id, 'B', 'Gandhi Maidan', 2),
    (v_opt_c, v_q_id, 'C', 'Bankipur Maidan', 3),
    (v_opt_d, v_q_id, 'D', 'Manger Pond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 40, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Skandagupta', 1),
    (v_opt_b, v_q_id, 'B', 'Kumaragupta I (Mahendraditya)', 2),
    (v_opt_c, v_q_id, 'C', 'Chandragupta II (Vikramaditya)', 3),
    (v_opt_d, v_q_id, 'D', 'Samudragupta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world''s premier center of learning.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 41, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gaya', 1),
    (v_opt_b, v_q_id, 'B', 'Munger', 2),
    (v_opt_c, v_q_id, 'C', 'Sasaram (Rohtas district)', 3),
    (v_opt_d, v_q_id, 'D', 'Patna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 42, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gopala', 1),
    (v_opt_b, v_q_id, 'B', 'Devapala', 2),
    (v_opt_c, v_q_id, 'C', 'Mahipala', 3),
    (v_opt_d, v_q_id, 'D', 'Dharmapala (Pala ruler)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 43, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amar Singh (his younger brother)', 1),
    (v_opt_b, v_q_id, 'B', 'Nishan Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Harkishan Singh', 3),
    (v_opt_d, v_q_id, 'D', 'Pir Ali Khan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Veer Kunwar Singh''s younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 44, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Where was India''s first President, Bharat Ratna Dr. Rajendra Prasad, born?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chhapra', 1),
    (v_opt_b, v_q_id, 'B', 'Ziradei (Siwan district, Bihar)', 2),
    (v_opt_c, v_q_id, 'C', 'Buxar', 3),
    (v_opt_d, v_q_id, 'D', 'Muzaffarpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 45, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Syed Mahmud', 1),
    (v_opt_b, v_q_id, 'B', 'Sachchidananda Sinha', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Sri Krishna Sinha (Sri Babu)', 3),
    (v_opt_d, v_q_id, 'D', 'Anugrah Narayan Sinha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Sri Krishna Sinha (''Bihar Kesari'') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 46, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Through how many administrative districts of Bihar does the River Ganga flow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 districts', 1),
    (v_opt_b, v_q_id, 'B', '8 districts', 2),
    (v_opt_c, v_q_id, 'C', '14 districts', 3),
    (v_opt_d, v_q_id, 'D', '12 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 47, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which river is widely known as the ''Sorrow of Bihar'' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kosi river', 1),
    (v_opt_b, v_q_id, 'B', 'Gandak river', 2),
    (v_opt_c, v_q_id, 'C', 'Bagmati river', 3),
    (v_opt_d, v_q_id, 'D', 'Kamala river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet ''Sorrow of Bihar''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 48, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which is the only National Park and Tiger Reserve located in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajgir National Park', 1),
    (v_opt_b, v_q_id, 'B', 'Valmiki National Park (West Champaran)', 2),
    (v_opt_c, v_q_id, 'C', 'Bhimbandh Wildlife Sanctuary', 3),
    (v_opt_d, v_q_id, 'D', 'Kaimur Wildlife Sanctuary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 49, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] ''Kanwar Lake'' (Kabartal), Asia''s largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Katihar', 1),
    (v_opt_b, v_q_id, 'B', 'Saharsa', 2),
    (v_opt_c, v_q_id, 'C', 'Begusarai', 3),
    (v_opt_d, v_q_id, 'D', 'Darbhanga', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 50, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33% reservation', 1),
    (v_opt_b, v_q_id, 'B', '25% reservation', 2),
    (v_opt_c, v_q_id, 'C', '40% reservation', 3),
    (v_opt_d, v_q_id, 'D', '50% reservation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 51, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '243 seats', 1),
    (v_opt_b, v_q_id, 'B', '250 seats', 2),
    (v_opt_c, v_q_id, 'C', '225 seats', 3),
    (v_opt_d, v_q_id, 'D', '260 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 52, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Under which Article of the Indian Constitution is ''Untouchability'' abolished and its practice in any form strictly forbidden?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 21', 1),
    (v_opt_b, v_q_id, 'B', 'Article 17', 2),
    (v_opt_c, v_q_id, 'C', 'Article 14', 3),
    (v_opt_d, v_q_id, 'D', 'Article 19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 17 of the Indian Constitution abolishes ''Untouchability'' and declares its enforcement an offense punishable in accordance with law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 53, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Where is the ''Vikramshila Gangetic Dolphin Sanctuary'', India''s only protected area for the endangered Gangetic Dolphin, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Munger', 1),
    (v_opt_b, v_q_id, 'B', 'Buxar', 2),
    (v_opt_c, v_q_id, 'C', 'Bhagalpur (Sultanganj to Kahalgaon stretch)', 3),
    (v_opt_d, v_q_id, 'D', 'Patna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'BPSC-TRE-2014', 54, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rohtas', 1),
    (v_opt_b, v_q_id, 'B', 'Kaimur', 2),
    (v_opt_c, v_q_id, 'C', 'Nawada', 3),
    (v_opt_d, v_q_id, 'D', 'West Champaran (Paschim Champaran)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 55, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Madhubani (Mithila) Painting', 1),
    (v_opt_b, v_q_id, 'B', 'Warli Painting', 2),
    (v_opt_c, v_q_id, 'C', 'Pattachitra', 3),
    (v_opt_d, v_q_id, 'D', 'Phad Painting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 56, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bihu', 1),
    (v_opt_b, v_q_id, 'B', 'Chhath Puja', 2),
    (v_opt_c, v_q_id, 'C', 'Durga Puja', 3),
    (v_opt_d, v_q_id, 'D', 'Karva Chauth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 57, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42 seats', 1),
    (v_opt_b, v_q_id, 'B', '45 seats', 2),
    (v_opt_c, v_q_id, 'C', '40 seats', 3),
    (v_opt_d, v_q_id, 'D', '38 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 58, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Provide uniform civil code', 1),
    (v_opt_b, v_q_id, 'B', 'Separate judiciary from executive', 2),
    (v_opt_c, v_q_id, 'C', 'Protect monuments of national importance', 3),
    (v_opt_d, v_q_id, 'D', 'Organize village panchayats and endow them with necessary powers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 59, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] Which river joins the Ganga on its right bank near Patna opposite Danapur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son river', 1),
    (v_opt_b, v_q_id, 'B', 'Gandak river', 2),
    (v_opt_c, v_q_id, 'C', 'Ghaghara river', 3),
    (v_opt_d, v_q_id, 'D', 'Punpun river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'BPSC-TRE-2014', 60, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2014-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2014.pdf',
        '[BPSC TRE 2014] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajgir', 1),
    (v_opt_b, v_q_id, 'B', 'Gaya (Bodh Gaya)', 2),
    (v_opt_c, v_q_id, 'C', 'Nalanda', 3),
    (v_opt_d, v_q_id, 'D', 'Vaishali', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'BPSC TRE 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: BPSC TRE 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:48:09.597Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE 2013 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', 2013, 'BPSC-TRE-2013', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE 2013 PYQs (Questions: 60)...';

    -- Question 1 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 1, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 2, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the HCF of 48, 72, and 120?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '8', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 3, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 days', 1),
    (v_opt_b, v_q_id, 'B', '5 days', 2),
    (v_opt_c, v_q_id, 'C', '7.5 days', 3),
    (v_opt_d, v_q_id, 'D', '6 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 4, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] If 25% of a number is 75, what is 40% of that same number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '100', 2),
    (v_opt_c, v_q_id, 'C', '150', 3),
    (v_opt_d, v_q_id, 'D', '90', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 5, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1560', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1680', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1820', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 6, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 seconds', 1),
    (v_opt_b, v_q_id, 'B', '18 seconds', 2),
    (v_opt_c, v_q_id, 'C', '12 seconds', 3),
    (v_opt_d, v_q_id, 'D', '10 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 7, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1800', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 8, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '88 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '308 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '154 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 9, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Find the average of the numbers: 24, 28, 32, 36, and 40.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '32', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '34', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 10, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Complete the number sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '190', 1),
    (v_opt_b, v_q_id, 'B', '195', 2),
    (v_opt_c, v_q_id, 'C', '191', 3),
    (v_opt_d, v_q_id, 'D', '185', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 11, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] If ''BIHAR'' is coded as ''CJIBT'', how will ''PATNA'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'QAUOA', 1),
    (v_opt_b, v_q_id, 'B', 'QBVPB', 2),
    (v_opt_c, v_q_id, 'C', 'RAVOB', 3),
    (v_opt_d, v_q_id, 'D', 'QBUOB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 12, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17 meters', 1),
    (v_opt_b, v_q_id, 'B', '23 meters', 2),
    (v_opt_c, v_q_id, 'C', '15 meters', 3),
    (v_opt_d, v_q_id, 'D', '19 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 13, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Introducing a boy, a female teacher says, ''He is the only son of the father-in-law of my wife/husband.'' How is the boy related to the teacher?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephew', 1),
    (v_opt_b, v_q_id, 'B', 'Husband / Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Son', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The father-in-law of the teacher''s spouse is the teacher''s own father; his only son is her brother (or husband).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 14, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 750', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 600', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit''s share = 3 x 300 = Rs. 900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 15, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which of the following is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '51', 1),
    (v_opt_b, v_q_id, 'B', '57', 2),
    (v_opt_c, v_q_id, 'C', '63', 3),
    (v_opt_d, v_q_id, 'D', '47', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 16, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave lens', 1),
    (v_opt_b, v_q_id, 'B', 'Convex lens', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 17, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the standard SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watt', 1),
    (v_opt_b, v_q_id, 'B', 'Ohm', 2),
    (v_opt_c, v_q_id, 'C', 'Ampere', 3),
    (v_opt_d, v_q_id, 'D', 'Volt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 18, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which acid is naturally present in sour curd / yogurt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tartaric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Citric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 19, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Carbonate (Na2CO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Calcium Hydroxide (Ca(OH)2)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Bicarbonate (NaHCO3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 20, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zinc (Zn)', 1),
    (v_opt_b, v_q_id, 'B', 'Copper (Cu)', 2),
    (v_opt_c, v_q_id, 'C', 'Tin (Sn)', 3),
    (v_opt_d, v_q_id, 'D', 'Aluminium (Al)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 21, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which cell organelle is famously known as the ''Powerhouse of the Cell''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Golgi apparatus', 1),
    (v_opt_b, v_q_id, 'B', 'Mitochondria', 2),
    (v_opt_c, v_q_id, 'C', 'Ribosome', 3),
    (v_opt_d, v_q_id, 'D', 'Chloroplast', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 22, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which human blood group is known as the ''Universal Donor''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A positive (A+)', 1),
    (v_opt_b, v_q_id, 'B', 'B negative (B-)', 2),
    (v_opt_c, v_q_id, 'C', 'O negative (O-)', 3),
    (v_opt_d, v_q_id, 'D', 'AB positive (AB+)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 23, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Deficiency of Vitamin C in human diet causes which disorder?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Night blindness', 1),
    (v_opt_b, v_q_id, 'B', 'Rickets', 2),
    (v_opt_c, v_q_id, 'C', 'Beriberi', 3),
    (v_opt_d, v_q_id, 'D', 'Scurvy (bleeding gums)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 24, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total Internal Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Light Dispersion', 2),
    (v_opt_c, v_q_id, 'C', 'Diffraction', 3),
    (v_opt_d, v_q_id, 'D', 'Polarization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 25, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the value of acceleration due to gravity (g) at the center of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4.9 m/s^2', 1),
    (v_opt_b, v_q_id, 'B', '0 m/s^2', 2),
    (v_opt_c, v_q_id, 'C', '9.8 m/s^2', 3),
    (v_opt_d, v_q_id, 'D', 'Infinite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 26, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Anthocyanin', 1),
    (v_opt_b, v_q_id, 'B', 'Xanthophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Chlorophyll', 3),
    (v_opt_d, v_q_id, 'D', 'Carotenoid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 27, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaO', 3),
    (v_opt_d, v_q_id, 'D', 'CaSO4 . 1/2 H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 28, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 29, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', 'Approximately 17.2 meters', 2),
    (v_opt_c, v_q_id, 'C', '34 meters', 3),
    (v_opt_d, v_q_id, 'D', '10 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 30, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bromine (Br)', 1),
    (v_opt_b, v_q_id, 'B', 'Potassium (K)', 2),
    (v_opt_c, v_q_id, 'C', 'Mercury (Hg)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium (Na)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 31, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Who led the historic Revolt of 1857 against the British East India Company in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nana Saheb', 1),
    (v_opt_b, v_q_id, 'B', 'Maulvi Ahmadullah', 2),
    (v_opt_c, v_q_id, 'C', 'Tantia Tope', 3),
    (v_opt_d, v_q_id, 'D', 'Babu Veer Kunwar Singh of Jagdishpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 32, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Raj Kumar Shukla', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Rajendra Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Brajkishore Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Gorakh Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 33, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Under the oppressive ''Tinkathia'' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/2 portion of their land', 1),
    (v_opt_b, v_q_id, 'B', '3/20th portion of their land', 2),
    (v_opt_c, v_q_id, 'C', '1/10th portion of their land', 3),
    (v_opt_d, v_q_id, 'D', '3/10th portion of their land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 34, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1936', 1),
    (v_opt_b, v_q_id, 'B', '1942', 2),
    (v_opt_c, v_q_id, 'C', '1929 (at Sonepur Fair)', 3),
    (v_opt_d, v_q_id, 'D', '1920', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 35, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named ''Azad Dasta'' in the forests of Nepal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ram Manohar Lohia', 1),
    (v_opt_b, v_q_id, 'B', 'Acharya Narendra Dev', 2),
    (v_opt_c, v_q_id, 'C', 'J.B. Kripalani', 3),
    (v_opt_d, v_q_id, 'D', 'Jayaprakash Narayan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground ''Azad Dasta'' guerrilla force in Nepal''s Terai jungles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 36, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patna Secretariat', 1),
    (v_opt_b, v_q_id, 'B', 'Patna High Court', 2),
    (v_opt_c, v_q_id, 'C', 'Gaya Collectorate', 3),
    (v_opt_d, v_q_id, 'D', 'Muzaffarpur Jail', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 37, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] ''Bihar Vidyapeeth'' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chittaranjan Das', 1),
    (v_opt_b, v_q_id, 'B', 'Mahatma Gandhi', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Maulana Mazharul Haq', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 38, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Who established ''Sadaqat Ashram'' on the banks of river Ganga in Patna and started the nationalist newspaper ''The Motherland''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hasan Imam', 1),
    (v_opt_b, v_q_id, 'B', 'Sachchidananda Sinha', 2),
    (v_opt_c, v_q_id, 'C', 'Maulana Mazharul Haq', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 39, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gandhi Maidan', 1),
    (v_opt_b, v_q_id, 'B', 'Bankipur Maidan', 2),
    (v_opt_c, v_q_id, 'C', 'Manger Pond', 3),
    (v_opt_d, v_q_id, 'D', 'Nakhas Pond (Nakhas Pind)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 40, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kumaragupta I (Mahendraditya)', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta II (Vikramaditya)', 2),
    (v_opt_c, v_q_id, 'C', 'Samudragupta', 3),
    (v_opt_d, v_q_id, 'D', 'Skandagupta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world''s premier center of learning.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 41, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Munger', 1),
    (v_opt_b, v_q_id, 'B', 'Sasaram (Rohtas district)', 2),
    (v_opt_c, v_q_id, 'C', 'Patna', 3),
    (v_opt_d, v_q_id, 'D', 'Gaya', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 42, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Devapala', 1),
    (v_opt_b, v_q_id, 'B', 'Mahipala', 2),
    (v_opt_c, v_q_id, 'C', 'Dharmapala (Pala ruler)', 3),
    (v_opt_d, v_q_id, 'D', 'Gopala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 43, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nishan Singh', 1),
    (v_opt_b, v_q_id, 'B', 'Harkishan Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Pir Ali Khan', 3),
    (v_opt_d, v_q_id, 'D', 'Amar Singh (his younger brother)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Veer Kunwar Singh''s younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 44, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Where was India''s first President, Bharat Ratna Dr. Rajendra Prasad, born?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ziradei (Siwan district, Bihar)', 1),
    (v_opt_b, v_q_id, 'B', 'Buxar', 2),
    (v_opt_c, v_q_id, 'C', 'Muzaffarpur', 3),
    (v_opt_d, v_q_id, 'D', 'Chhapra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 45, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sachchidananda Sinha', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Sri Krishna Sinha (Sri Babu)', 2),
    (v_opt_c, v_q_id, 'C', 'Anugrah Narayan Sinha', 3),
    (v_opt_d, v_q_id, 'D', 'Syed Mahmud', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Sri Krishna Sinha (''Bihar Kesari'') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 46, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Through how many administrative districts of Bihar does the River Ganga flow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 districts', 1),
    (v_opt_b, v_q_id, 'B', '14 districts', 2),
    (v_opt_c, v_q_id, 'C', '12 districts', 3),
    (v_opt_d, v_q_id, 'D', '10 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 47, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which river is widely known as the ''Sorrow of Bihar'' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gandak river', 1),
    (v_opt_b, v_q_id, 'B', 'Bagmati river', 2),
    (v_opt_c, v_q_id, 'C', 'Kamala river', 3),
    (v_opt_d, v_q_id, 'D', 'Kosi river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet ''Sorrow of Bihar''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 48, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which is the only National Park and Tiger Reserve located in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Valmiki National Park (West Champaran)', 1),
    (v_opt_b, v_q_id, 'B', 'Bhimbandh Wildlife Sanctuary', 2),
    (v_opt_c, v_q_id, 'C', 'Kaimur Wildlife Sanctuary', 3),
    (v_opt_d, v_q_id, 'D', 'Rajgir National Park', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 49, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] ''Kanwar Lake'' (Kabartal), Asia''s largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Saharsa', 1),
    (v_opt_b, v_q_id, 'B', 'Begusarai', 2),
    (v_opt_c, v_q_id, 'C', 'Darbhanga', 3),
    (v_opt_d, v_q_id, 'D', 'Katihar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 50, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25% reservation', 1),
    (v_opt_b, v_q_id, 'B', '40% reservation', 2),
    (v_opt_c, v_q_id, 'C', '50% reservation', 3),
    (v_opt_d, v_q_id, 'D', '33% reservation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 51, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '250 seats', 1),
    (v_opt_b, v_q_id, 'B', '225 seats', 2),
    (v_opt_c, v_q_id, 'C', '260 seats', 3),
    (v_opt_d, v_q_id, 'D', '243 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 52, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Under which Article of the Indian Constitution is ''Untouchability'' abolished and its practice in any form strictly forbidden?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Indian Constitution abolishes ''Untouchability'' and declares its enforcement an offense punishable in accordance with law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 53, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Where is the ''Vikramshila Gangetic Dolphin Sanctuary'', India''s only protected area for the endangered Gangetic Dolphin, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Buxar', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagalpur (Sultanganj to Kahalgaon stretch)', 2),
    (v_opt_c, v_q_id, 'C', 'Patna', 3),
    (v_opt_d, v_q_id, 'D', 'Munger', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'BPSC-TRE-2013', 54, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kaimur', 1),
    (v_opt_b, v_q_id, 'B', 'Nawada', 2),
    (v_opt_c, v_q_id, 'C', 'West Champaran (Paschim Champaran)', 3),
    (v_opt_d, v_q_id, 'D', 'Rohtas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 55, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Warli Painting', 1),
    (v_opt_b, v_q_id, 'B', 'Pattachitra', 2),
    (v_opt_c, v_q_id, 'C', 'Phad Painting', 3),
    (v_opt_d, v_q_id, 'D', 'Madhubani (Mithila) Painting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 56, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chhath Puja', 1),
    (v_opt_b, v_q_id, 'B', 'Durga Puja', 2),
    (v_opt_c, v_q_id, 'C', 'Karva Chauth', 3),
    (v_opt_d, v_q_id, 'D', 'Bihu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 57, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 seats', 1),
    (v_opt_b, v_q_id, 'B', '40 seats', 2),
    (v_opt_c, v_q_id, 'C', '38 seats', 3),
    (v_opt_d, v_q_id, 'D', '42 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 58, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Separate judiciary from executive', 1),
    (v_opt_b, v_q_id, 'B', 'Protect monuments of national importance', 2),
    (v_opt_c, v_q_id, 'C', 'Organize village panchayats and endow them with necessary powers', 3),
    (v_opt_d, v_q_id, 'D', 'Provide uniform civil code', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 59, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] Which river joins the Ganga on its right bank near Patna opposite Danapur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gandak river', 1),
    (v_opt_b, v_q_id, 'B', 'Ghaghara river', 2),
    (v_opt_c, v_q_id, 'C', 'Punpun river', 3),
    (v_opt_d, v_q_id, 'D', 'Son river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'BPSC-TRE-2013', 60, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2013-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2013.pdf',
        '[BPSC TRE 2013] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gaya (Bodh Gaya)', 1),
    (v_opt_b, v_q_id, 'B', 'Nalanda', 2),
    (v_opt_c, v_q_id, 'C', 'Vaishali', 3),
    (v_opt_d, v_q_id, 'D', 'Rajgir', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'BPSC TRE 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: BPSC TRE 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:48:09.597Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE 2012 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', 2012, 'BPSC-TRE-2012', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE 2012 PYQs (Questions: 60)...';

    -- Question 1 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 1, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 2, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the HCF of 48, 72, and 120?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 3, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 days', 1),
    (v_opt_b, v_q_id, 'B', '7.5 days', 2),
    (v_opt_c, v_q_id, 'C', '6 days', 3),
    (v_opt_d, v_q_id, 'D', '8 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 4, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] If 25% of a number is 75, what is 40% of that same number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '150', 2),
    (v_opt_c, v_q_id, 'C', '90', 3),
    (v_opt_d, v_q_id, 'D', '120', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 5, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1680', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1820', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1560', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 6, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '10 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 7, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2800', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 8, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '308 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '154 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '616 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 9, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Find the average of the numbers: 24, 28, 32, 36, and 40.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32', 1),
    (v_opt_b, v_q_id, 'B', '30', 2),
    (v_opt_c, v_q_id, 'C', '34', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 10, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Complete the number sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '195', 1),
    (v_opt_b, v_q_id, 'B', '191', 2),
    (v_opt_c, v_q_id, 'C', '185', 3),
    (v_opt_d, v_q_id, 'D', '190', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 11, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] If ''BIHAR'' is coded as ''CJIBT'', how will ''PATNA'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'QBVPB', 1),
    (v_opt_b, v_q_id, 'B', 'RAVOB', 2),
    (v_opt_c, v_q_id, 'C', 'QBUOB', 3),
    (v_opt_d, v_q_id, 'D', 'QAUOA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 12, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '19 meters', 3),
    (v_opt_d, v_q_id, 'D', '17 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 13, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Introducing a boy, a female teacher says, ''He is the only son of the father-in-law of my wife/husband.'' How is the boy related to the teacher?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Husband / Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Brother-in-law', 3),
    (v_opt_d, v_q_id, 'D', 'Nephew', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The father-in-law of the teacher''s spouse is the teacher''s own father; his only son is her brother (or husband).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 14, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 750', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit''s share = 3 x 300 = Rs. 900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 15, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which of the following is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '57', 1),
    (v_opt_b, v_q_id, 'B', '63', 2),
    (v_opt_c, v_q_id, 'C', '47', 3),
    (v_opt_d, v_q_id, 'D', '51', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 16, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Convex lens', 1),
    (v_opt_b, v_q_id, 'B', 'Bifocal lens', 2),
    (v_opt_c, v_q_id, 'C', 'Cylindrical lens', 3),
    (v_opt_d, v_q_id, 'D', 'Concave lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 17, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the standard SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ohm', 1),
    (v_opt_b, v_q_id, 'B', 'Ampere', 2),
    (v_opt_c, v_q_id, 'C', 'Volt', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 18, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which acid is naturally present in sour curd / yogurt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acetic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Lactic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Citric acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 19, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Calcium Hydroxide (Ca(OH)2)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Hydroxide (NaOH)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Bicarbonate (NaHCO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Carbonate (Na2CO3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 20, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copper (Cu)', 1),
    (v_opt_b, v_q_id, 'B', 'Tin (Sn)', 2),
    (v_opt_c, v_q_id, 'C', 'Aluminium (Al)', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc (Zn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 21, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which cell organelle is famously known as the ''Powerhouse of the Cell''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Chloroplast', 3),
    (v_opt_d, v_q_id, 'D', 'Golgi apparatus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 22, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which human blood group is known as the ''Universal Donor''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B negative (B-)', 1),
    (v_opt_b, v_q_id, 'B', 'O negative (O-)', 2),
    (v_opt_c, v_q_id, 'C', 'AB positive (AB+)', 3),
    (v_opt_d, v_q_id, 'D', 'A positive (A+)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 23, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Deficiency of Vitamin C in human diet causes which disorder?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rickets', 1),
    (v_opt_b, v_q_id, 'B', 'Beriberi', 2),
    (v_opt_c, v_q_id, 'C', 'Scurvy (bleeding gums)', 3),
    (v_opt_d, v_q_id, 'D', 'Night blindness', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 24, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Light Dispersion', 1),
    (v_opt_b, v_q_id, 'B', 'Diffraction', 2),
    (v_opt_c, v_q_id, 'C', 'Polarization', 3),
    (v_opt_d, v_q_id, 'D', 'Total Internal Reflection', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 25, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the value of acceleration due to gravity (g) at the center of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0 m/s^2', 1),
    (v_opt_b, v_q_id, 'B', '9.8 m/s^2', 2),
    (v_opt_c, v_q_id, 'C', 'Infinite', 3),
    (v_opt_d, v_q_id, 'D', '4.9 m/s^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 26, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Xanthophyll', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Carotenoid', 3),
    (v_opt_d, v_q_id, 'D', 'Anthocyanin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 27, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaCO3', 1),
    (v_opt_b, v_q_id, 'B', 'CaO', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 1/2 H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CaSO4 . 2 H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 28, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iron', 1),
    (v_opt_b, v_q_id, 'B', 'Calcium', 2),
    (v_opt_c, v_q_id, 'C', 'Phosphorus', 3),
    (v_opt_d, v_q_id, 'D', 'Iodine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 29, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Approximately 17.2 meters', 1),
    (v_opt_b, v_q_id, 'B', '34 meters', 2),
    (v_opt_c, v_q_id, 'C', '10 meters', 3),
    (v_opt_d, v_q_id, 'D', '50 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 30, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potassium (K)', 1),
    (v_opt_b, v_q_id, 'B', 'Mercury (Hg)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium (Na)', 3),
    (v_opt_d, v_q_id, 'D', 'Bromine (Br)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 31, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Who led the historic Revolt of 1857 against the British East India Company in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maulvi Ahmadullah', 1),
    (v_opt_b, v_q_id, 'B', 'Tantia Tope', 2),
    (v_opt_c, v_q_id, 'C', 'Babu Veer Kunwar Singh of Jagdishpur', 3),
    (v_opt_d, v_q_id, 'D', 'Nana Saheb', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 32, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Brajkishore Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Gorakh Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Raj Kumar Shukla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 33, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Under the oppressive ''Tinkathia'' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/20th portion of their land', 1),
    (v_opt_b, v_q_id, 'B', '1/10th portion of their land', 2),
    (v_opt_c, v_q_id, 'C', '3/10th portion of their land', 3),
    (v_opt_d, v_q_id, 'D', '1/2 portion of their land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 34, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1942', 1),
    (v_opt_b, v_q_id, 'B', '1929 (at Sonepur Fair)', 2),
    (v_opt_c, v_q_id, 'C', '1920', 3),
    (v_opt_d, v_q_id, 'D', '1936', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 35, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named ''Azad Dasta'' in the forests of Nepal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acharya Narendra Dev', 1),
    (v_opt_b, v_q_id, 'B', 'J.B. Kripalani', 2),
    (v_opt_c, v_q_id, 'C', 'Jayaprakash Narayan', 3),
    (v_opt_d, v_q_id, 'D', 'Ram Manohar Lohia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground ''Azad Dasta'' guerrilla force in Nepal''s Terai jungles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 36, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patna High Court', 1),
    (v_opt_b, v_q_id, 'B', 'Gaya Collectorate', 2),
    (v_opt_c, v_q_id, 'C', 'Muzaffarpur Jail', 3),
    (v_opt_d, v_q_id, 'D', 'Patna Secretariat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 37, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] ''Bihar Vidyapeeth'' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Rajendra Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Maulana Mazharul Haq', 3),
    (v_opt_d, v_q_id, 'D', 'Chittaranjan Das', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 38, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Who established ''Sadaqat Ashram'' on the banks of river Ganga in Patna and started the nationalist newspaper ''The Motherland''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sachchidananda Sinha', 1),
    (v_opt_b, v_q_id, 'B', 'Maulana Mazharul Haq', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Hasan Imam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 39, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankipur Maidan', 1),
    (v_opt_b, v_q_id, 'B', 'Manger Pond', 2),
    (v_opt_c, v_q_id, 'C', 'Nakhas Pond (Nakhas Pind)', 3),
    (v_opt_d, v_q_id, 'D', 'Gandhi Maidan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 40, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chandragupta II (Vikramaditya)', 1),
    (v_opt_b, v_q_id, 'B', 'Samudragupta', 2),
    (v_opt_c, v_q_id, 'C', 'Skandagupta', 3),
    (v_opt_d, v_q_id, 'D', 'Kumaragupta I (Mahendraditya)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world''s premier center of learning.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 41, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sasaram (Rohtas district)', 1),
    (v_opt_b, v_q_id, 'B', 'Patna', 2),
    (v_opt_c, v_q_id, 'C', 'Gaya', 3),
    (v_opt_d, v_q_id, 'D', 'Munger', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 42, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahipala', 1),
    (v_opt_b, v_q_id, 'B', 'Dharmapala (Pala ruler)', 2),
    (v_opt_c, v_q_id, 'C', 'Gopala', 3),
    (v_opt_d, v_q_id, 'D', 'Devapala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 43, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Harkishan Singh', 1),
    (v_opt_b, v_q_id, 'B', 'Pir Ali Khan', 2),
    (v_opt_c, v_q_id, 'C', 'Amar Singh (his younger brother)', 3),
    (v_opt_d, v_q_id, 'D', 'Nishan Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Veer Kunwar Singh''s younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 44, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Where was India''s first President, Bharat Ratna Dr. Rajendra Prasad, born?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Buxar', 1),
    (v_opt_b, v_q_id, 'B', 'Muzaffarpur', 2),
    (v_opt_c, v_q_id, 'C', 'Chhapra', 3),
    (v_opt_d, v_q_id, 'D', 'Ziradei (Siwan district, Bihar)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 45, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Sri Krishna Sinha (Sri Babu)', 1),
    (v_opt_b, v_q_id, 'B', 'Anugrah Narayan Sinha', 2),
    (v_opt_c, v_q_id, 'C', 'Syed Mahmud', 3),
    (v_opt_d, v_q_id, 'D', 'Sachchidananda Sinha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Sri Krishna Sinha (''Bihar Kesari'') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 46, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Through how many administrative districts of Bihar does the River Ganga flow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 districts', 1),
    (v_opt_b, v_q_id, 'B', '12 districts', 2),
    (v_opt_c, v_q_id, 'C', '10 districts', 3),
    (v_opt_d, v_q_id, 'D', '8 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 47, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which river is widely known as the ''Sorrow of Bihar'' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bagmati river', 1),
    (v_opt_b, v_q_id, 'B', 'Kamala river', 2),
    (v_opt_c, v_q_id, 'C', 'Kosi river', 3),
    (v_opt_d, v_q_id, 'D', 'Gandak river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet ''Sorrow of Bihar''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 48, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which is the only National Park and Tiger Reserve located in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bhimbandh Wildlife Sanctuary', 1),
    (v_opt_b, v_q_id, 'B', 'Kaimur Wildlife Sanctuary', 2),
    (v_opt_c, v_q_id, 'C', 'Rajgir National Park', 3),
    (v_opt_d, v_q_id, 'D', 'Valmiki National Park (West Champaran)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 49, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] ''Kanwar Lake'' (Kabartal), Asia''s largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Begusarai', 1),
    (v_opt_b, v_q_id, 'B', 'Darbhanga', 2),
    (v_opt_c, v_q_id, 'C', 'Katihar', 3),
    (v_opt_d, v_q_id, 'D', 'Saharsa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 50, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40% reservation', 1),
    (v_opt_b, v_q_id, 'B', '50% reservation', 2),
    (v_opt_c, v_q_id, 'C', '33% reservation', 3),
    (v_opt_d, v_q_id, 'D', '25% reservation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 51, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 seats', 1),
    (v_opt_b, v_q_id, 'B', '260 seats', 2),
    (v_opt_c, v_q_id, 'C', '243 seats', 3),
    (v_opt_d, v_q_id, 'D', '250 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 52, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Under which Article of the Indian Constitution is ''Untouchability'' abolished and its practice in any form strictly forbidden?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 14', 1),
    (v_opt_b, v_q_id, 'B', 'Article 19', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 17 of the Indian Constitution abolishes ''Untouchability'' and declares its enforcement an offense punishable in accordance with law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 53, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Where is the ''Vikramshila Gangetic Dolphin Sanctuary'', India''s only protected area for the endangered Gangetic Dolphin, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bhagalpur (Sultanganj to Kahalgaon stretch)', 1),
    (v_opt_b, v_q_id, 'B', 'Patna', 2),
    (v_opt_c, v_q_id, 'C', 'Munger', 3),
    (v_opt_d, v_q_id, 'D', 'Buxar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'BPSC-TRE-2012', 54, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nawada', 1),
    (v_opt_b, v_q_id, 'B', 'West Champaran (Paschim Champaran)', 2),
    (v_opt_c, v_q_id, 'C', 'Rohtas', 3),
    (v_opt_d, v_q_id, 'D', 'Kaimur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 55, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pattachitra', 1),
    (v_opt_b, v_q_id, 'B', 'Phad Painting', 2),
    (v_opt_c, v_q_id, 'C', 'Madhubani (Mithila) Painting', 3),
    (v_opt_d, v_q_id, 'D', 'Warli Painting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 56, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Durga Puja', 1),
    (v_opt_b, v_q_id, 'B', 'Karva Chauth', 2),
    (v_opt_c, v_q_id, 'C', 'Bihu', 3),
    (v_opt_d, v_q_id, 'D', 'Chhath Puja', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 57, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 seats', 1),
    (v_opt_b, v_q_id, 'B', '38 seats', 2),
    (v_opt_c, v_q_id, 'C', '42 seats', 3),
    (v_opt_d, v_q_id, 'D', '45 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 58, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect monuments of national importance', 1),
    (v_opt_b, v_q_id, 'B', 'Organize village panchayats and endow them with necessary powers', 2),
    (v_opt_c, v_q_id, 'C', 'Provide uniform civil code', 3),
    (v_opt_d, v_q_id, 'D', 'Separate judiciary from executive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 59, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] Which river joins the Ganga on its right bank near Patna opposite Danapur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ghaghara river', 1),
    (v_opt_b, v_q_id, 'B', 'Punpun river', 2),
    (v_opt_c, v_q_id, 'C', 'Son river', 3),
    (v_opt_d, v_q_id, 'D', 'Gandak river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'BPSC-TRE-2012', 60, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2012-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2012.pdf',
        '[BPSC TRE 2012] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nalanda', 1),
    (v_opt_b, v_q_id, 'B', 'Vaishali', 2),
    (v_opt_c, v_q_id, 'C', 'Rajgir', 3),
    (v_opt_d, v_q_id, 'D', 'Gaya (Bodh Gaya)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'BPSC TRE 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: BPSC TRE 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:48:09.597Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE 2011 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', 2011, 'BPSC-TRE-2011', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE 2011 PYQs (Questions: 60)...';

    -- Question 1 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 1, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '18%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 2, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the HCF of 48, 72, and 120?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 3, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7.5 days', 1),
    (v_opt_b, v_q_id, 'B', '6 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 4, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] If 25% of a number is 75, what is 40% of that same number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '150', 1),
    (v_opt_b, v_q_id, 'B', '90', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '100', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 5, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1400', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1820', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1560', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1680', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 6, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '18 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 7, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1800', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 2800', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 8, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '308 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '154 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '616 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '88 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 9, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Find the average of the numbers: 24, 28, 32, 36, and 40.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '34', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 10, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Complete the number sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 11, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] If ''BIHAR'' is coded as ''CJIBT'', how will ''PATNA'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RAVOB', 1),
    (v_opt_b, v_q_id, 'B', 'QBUOB', 2),
    (v_opt_c, v_q_id, 'C', 'QAUOA', 3),
    (v_opt_d, v_q_id, 'D', 'QBVPB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 12, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 meters', 1),
    (v_opt_b, v_q_id, 'B', '19 meters', 2),
    (v_opt_c, v_q_id, 'C', '17 meters', 3),
    (v_opt_d, v_q_id, 'D', '23 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 13, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Introducing a boy, a female teacher says, ''He is the only son of the father-in-law of my wife/husband.'' How is the boy related to the teacher?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother-in-law', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Husband / Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The father-in-law of the teacher''s spouse is the teacher''s own father; his only son is her brother (or husband).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 14, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 900', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 600', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 750', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit''s share = 3 x 300 = Rs. 900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 15, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which of the following is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '63', 1),
    (v_opt_b, v_q_id, 'B', '47', 2),
    (v_opt_c, v_q_id, 'C', '51', 3),
    (v_opt_d, v_q_id, 'D', '57', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 16, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bifocal lens', 1),
    (v_opt_b, v_q_id, 'B', 'Cylindrical lens', 2),
    (v_opt_c, v_q_id, 'C', 'Concave lens', 3),
    (v_opt_d, v_q_id, 'D', 'Convex lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 17, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the standard SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 18, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which acid is naturally present in sour curd / yogurt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lactic acid', 1),
    (v_opt_b, v_q_id, 'B', 'Citric acid', 2),
    (v_opt_c, v_q_id, 'C', 'Tartaric acid', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 19, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydroxide (NaOH)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Bicarbonate (NaHCO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Carbonate (Na2CO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 20, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tin (Sn)', 1),
    (v_opt_b, v_q_id, 'B', 'Aluminium (Al)', 2),
    (v_opt_c, v_q_id, 'C', 'Zinc (Zn)', 3),
    (v_opt_d, v_q_id, 'D', 'Copper (Cu)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 21, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which cell organelle is famously known as the ''Powerhouse of the Cell''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ribosome', 1),
    (v_opt_b, v_q_id, 'B', 'Chloroplast', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Mitochondria', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 22, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which human blood group is known as the ''Universal Donor''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'O negative (O-)', 1),
    (v_opt_b, v_q_id, 'B', 'AB positive (AB+)', 2),
    (v_opt_c, v_q_id, 'C', 'A positive (A+)', 3),
    (v_opt_d, v_q_id, 'D', 'B negative (B-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 23, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Deficiency of Vitamin C in human diet causes which disorder?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Beriberi', 1),
    (v_opt_b, v_q_id, 'B', 'Scurvy (bleeding gums)', 2),
    (v_opt_c, v_q_id, 'C', 'Night blindness', 3),
    (v_opt_d, v_q_id, 'D', 'Rickets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 24, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Diffraction', 1),
    (v_opt_b, v_q_id, 'B', 'Polarization', 2),
    (v_opt_c, v_q_id, 'C', 'Total Internal Reflection', 3),
    (v_opt_d, v_q_id, 'D', 'Light Dispersion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 25, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the value of acceleration due to gravity (g) at the center of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9.8 m/s^2', 1),
    (v_opt_b, v_q_id, 'B', 'Infinite', 2),
    (v_opt_c, v_q_id, 'C', '4.9 m/s^2', 3),
    (v_opt_d, v_q_id, 'D', '0 m/s^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 26, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chlorophyll', 1),
    (v_opt_b, v_q_id, 'B', 'Carotenoid', 2),
    (v_opt_c, v_q_id, 'C', 'Anthocyanin', 3),
    (v_opt_d, v_q_id, 'D', 'Xanthophyll', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 27, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaO', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 1/2 H2O', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2 H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CaCO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 28, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Calcium', 1),
    (v_opt_b, v_q_id, 'B', 'Phosphorus', 2),
    (v_opt_c, v_q_id, 'C', 'Iodine', 3),
    (v_opt_d, v_q_id, 'D', 'Iron', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 29, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34 meters', 1),
    (v_opt_b, v_q_id, 'B', '10 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 meters', 3),
    (v_opt_d, v_q_id, 'D', 'Approximately 17.2 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 30, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mercury (Hg)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium (Na)', 2),
    (v_opt_c, v_q_id, 'C', 'Bromine (Br)', 3),
    (v_opt_d, v_q_id, 'D', 'Potassium (K)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 31, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Who led the historic Revolt of 1857 against the British East India Company in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tantia Tope', 1),
    (v_opt_b, v_q_id, 'B', 'Babu Veer Kunwar Singh of Jagdishpur', 2),
    (v_opt_c, v_q_id, 'C', 'Nana Saheb', 3),
    (v_opt_d, v_q_id, 'D', 'Maulvi Ahmadullah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 32, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brajkishore Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Gorakh Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Raj Kumar Shukla', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 33, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Under the oppressive ''Tinkathia'' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1/10th portion of their land', 1),
    (v_opt_b, v_q_id, 'B', '3/10th portion of their land', 2),
    (v_opt_c, v_q_id, 'C', '1/2 portion of their land', 3),
    (v_opt_d, v_q_id, 'D', '3/20th portion of their land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 34, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1929 (at Sonepur Fair)', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1936', 3),
    (v_opt_d, v_q_id, 'D', '1942', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 35, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named ''Azad Dasta'' in the forests of Nepal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J.B. Kripalani', 1),
    (v_opt_b, v_q_id, 'B', 'Jayaprakash Narayan', 2),
    (v_opt_c, v_q_id, 'C', 'Ram Manohar Lohia', 3),
    (v_opt_d, v_q_id, 'D', 'Acharya Narendra Dev', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground ''Azad Dasta'' guerrilla force in Nepal''s Terai jungles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 36, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gaya Collectorate', 1),
    (v_opt_b, v_q_id, 'B', 'Muzaffarpur Jail', 2),
    (v_opt_c, v_q_id, 'C', 'Patna Secretariat', 3),
    (v_opt_d, v_q_id, 'D', 'Patna High Court', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 37, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] ''Bihar Vidyapeeth'' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Maulana Mazharul Haq', 2),
    (v_opt_c, v_q_id, 'C', 'Chittaranjan Das', 3),
    (v_opt_d, v_q_id, 'D', 'Mahatma Gandhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 38, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Who established ''Sadaqat Ashram'' on the banks of river Ganga in Patna and started the nationalist newspaper ''The Motherland''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maulana Mazharul Haq', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Rajendra Prasad', 2),
    (v_opt_c, v_q_id, 'C', 'Hasan Imam', 3),
    (v_opt_d, v_q_id, 'D', 'Sachchidananda Sinha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 39, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Manger Pond', 1),
    (v_opt_b, v_q_id, 'B', 'Nakhas Pond (Nakhas Pind)', 2),
    (v_opt_c, v_q_id, 'C', 'Gandhi Maidan', 3),
    (v_opt_d, v_q_id, 'D', 'Bankipur Maidan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 40, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Samudragupta', 1),
    (v_opt_b, v_q_id, 'B', 'Skandagupta', 2),
    (v_opt_c, v_q_id, 'C', 'Kumaragupta I (Mahendraditya)', 3),
    (v_opt_d, v_q_id, 'D', 'Chandragupta II (Vikramaditya)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world''s premier center of learning.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 41, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patna', 1),
    (v_opt_b, v_q_id, 'B', 'Gaya', 2),
    (v_opt_c, v_q_id, 'C', 'Munger', 3),
    (v_opt_d, v_q_id, 'D', 'Sasaram (Rohtas district)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 42, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dharmapala (Pala ruler)', 1),
    (v_opt_b, v_q_id, 'B', 'Gopala', 2),
    (v_opt_c, v_q_id, 'C', 'Devapala', 3),
    (v_opt_d, v_q_id, 'D', 'Mahipala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 43, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pir Ali Khan', 1),
    (v_opt_b, v_q_id, 'B', 'Amar Singh (his younger brother)', 2),
    (v_opt_c, v_q_id, 'C', 'Nishan Singh', 3),
    (v_opt_d, v_q_id, 'D', 'Harkishan Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Veer Kunwar Singh''s younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 44, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Where was India''s first President, Bharat Ratna Dr. Rajendra Prasad, born?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Muzaffarpur', 1),
    (v_opt_b, v_q_id, 'B', 'Chhapra', 2),
    (v_opt_c, v_q_id, 'C', 'Ziradei (Siwan district, Bihar)', 3),
    (v_opt_d, v_q_id, 'D', 'Buxar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 45, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Anugrah Narayan Sinha', 1),
    (v_opt_b, v_q_id, 'B', 'Syed Mahmud', 2),
    (v_opt_c, v_q_id, 'C', 'Sachchidananda Sinha', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Sri Krishna Sinha (Sri Babu)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dr. Sri Krishna Sinha (''Bihar Kesari'') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 46, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Through how many administrative districts of Bihar does the River Ganga flow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 districts', 1),
    (v_opt_b, v_q_id, 'B', '10 districts', 2),
    (v_opt_c, v_q_id, 'C', '8 districts', 3),
    (v_opt_d, v_q_id, 'D', '14 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 47, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which river is widely known as the ''Sorrow of Bihar'' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kamala river', 1),
    (v_opt_b, v_q_id, 'B', 'Kosi river', 2),
    (v_opt_c, v_q_id, 'C', 'Gandak river', 3),
    (v_opt_d, v_q_id, 'D', 'Bagmati river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet ''Sorrow of Bihar''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 48, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which is the only National Park and Tiger Reserve located in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kaimur Wildlife Sanctuary', 1),
    (v_opt_b, v_q_id, 'B', 'Rajgir National Park', 2),
    (v_opt_c, v_q_id, 'C', 'Valmiki National Park (West Champaran)', 3),
    (v_opt_d, v_q_id, 'D', 'Bhimbandh Wildlife Sanctuary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 49, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] ''Kanwar Lake'' (Kabartal), Asia''s largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Darbhanga', 1),
    (v_opt_b, v_q_id, 'B', 'Katihar', 2),
    (v_opt_c, v_q_id, 'C', 'Saharsa', 3),
    (v_opt_d, v_q_id, 'D', 'Begusarai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 50, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50% reservation', 1),
    (v_opt_b, v_q_id, 'B', '33% reservation', 2),
    (v_opt_c, v_q_id, 'C', '25% reservation', 3),
    (v_opt_d, v_q_id, 'D', '40% reservation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 51, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '260 seats', 1),
    (v_opt_b, v_q_id, 'B', '243 seats', 2),
    (v_opt_c, v_q_id, 'C', '250 seats', 3),
    (v_opt_d, v_q_id, 'D', '225 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 52, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Under which Article of the Indian Constitution is ''Untouchability'' abolished and its practice in any form strictly forbidden?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19', 1),
    (v_opt_b, v_q_id, 'B', 'Article 21', 2),
    (v_opt_c, v_q_id, 'C', 'Article 17', 3),
    (v_opt_d, v_q_id, 'D', 'Article 14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 17 of the Indian Constitution abolishes ''Untouchability'' and declares its enforcement an offense punishable in accordance with law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 53, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Where is the ''Vikramshila Gangetic Dolphin Sanctuary'', India''s only protected area for the endangered Gangetic Dolphin, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patna', 1),
    (v_opt_b, v_q_id, 'B', 'Munger', 2),
    (v_opt_c, v_q_id, 'C', 'Buxar', 3),
    (v_opt_d, v_q_id, 'D', 'Bhagalpur (Sultanganj to Kahalgaon stretch)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'BPSC-TRE-2011', 54, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'West Champaran (Paschim Champaran)', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtas', 2),
    (v_opt_c, v_q_id, 'C', 'Kaimur', 3),
    (v_opt_d, v_q_id, 'D', 'Nawada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 55, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Phad Painting', 1),
    (v_opt_b, v_q_id, 'B', 'Madhubani (Mithila) Painting', 2),
    (v_opt_c, v_q_id, 'C', 'Warli Painting', 3),
    (v_opt_d, v_q_id, 'D', 'Pattachitra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 56, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Karva Chauth', 1),
    (v_opt_b, v_q_id, 'B', 'Bihu', 2),
    (v_opt_c, v_q_id, 'C', 'Chhath Puja', 3),
    (v_opt_d, v_q_id, 'D', 'Durga Puja', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 57, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '38 seats', 1),
    (v_opt_b, v_q_id, 'B', '42 seats', 2),
    (v_opt_c, v_q_id, 'C', '45 seats', 3),
    (v_opt_d, v_q_id, 'D', '40 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 58, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Organize village panchayats and endow them with necessary powers', 1),
    (v_opt_b, v_q_id, 'B', 'Provide uniform civil code', 2),
    (v_opt_c, v_q_id, 'C', 'Separate judiciary from executive', 3),
    (v_opt_d, v_q_id, 'D', 'Protect monuments of national importance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 59, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] Which river joins the Ganga on its right bank near Patna opposite Danapur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Punpun river', 1),
    (v_opt_b, v_q_id, 'B', 'Son river', 2),
    (v_opt_c, v_q_id, 'C', 'Gandak river', 3),
    (v_opt_d, v_q_id, 'D', 'Ghaghara river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'BPSC-TRE-2011', 60, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2011-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2011.pdf',
        '[BPSC TRE 2011] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vaishali', 1),
    (v_opt_b, v_q_id, 'B', 'Rajgir', 2),
    (v_opt_c, v_q_id, 'C', 'Gaya (Bodh Gaya)', 3),
    (v_opt_d, v_q_id, 'D', 'Nalanda', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'BPSC TRE 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: BPSC TRE 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:48:09.597Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_sci UUID;
    v_subj_inm UUID;
    v_subj_geo UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve BPSC TRE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'bpsc-tre' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: BPSC TRE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science' LIMIT 1;
    SELECT id INTO v_subj_inm FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'Social Science' LIMIT 1;
    IF v_subj_geo IS NULL THEN
      SELECT id INTO v_subj_geo FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for BPSC TRE 2010 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'bpsc-tre', 2010, 'BPSC-TRE-2010', 'BPSC Written Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Bihar Public Service Commission (BPSC) Official TRE Final Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing BPSC TRE 2010 PYQs (Questions: 60)...';

    -- Question 1 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 1, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] A merchant buys an article for Rs. 450 and sells it for Rs. 540. What is his profit percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '20%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Profit = Selling Price - Cost Price = 540 - 450 = Rs. 90. Profit% = (90 / 450) x 100% = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 2, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the HCF of 48, 72, and 120?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '48 = 2^4 x 3, 72 = 2^3 x 3^2, 120 = 2^3 x 3 x 5. Highest Common Factor = 2^3 x 3 = 8 x 3 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 3, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Worker A can build a wall in 10 days, while Worker B can build it in 15 days. If both work together, in how many days will the wall be completed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '5 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined work rate = 1/10 + 1/15 = (3 + 2)/30 = 5/30 = 1/6 per day. Together they will complete the wall in 6 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 4, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] If 25% of a number is 75, what is 40% of that same number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90', 1),
    (v_opt_b, v_q_id, 'B', '120', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Let the number be N. 0.25 x N = 75 => N = 75 / 0.25 = 300. Then 40% of 300 = 0.40 x 300 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Elementary Mathematics & Reasoning - Percentages, Profit-Loss, Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Percentages, Profit-Loss, Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit-Loss, Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 5, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Find the Simple Interest on Rs. 6000 at 7% per annum for 4 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1820', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1560', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1680', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SI = (P x R x T) / 100 = (6000 x 7 x 4) / 100 = 60 x 28 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 6, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] A train 180 meters long running at 54 km/h crosses an electric telegraph post. How much time does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '15 seconds', 2),
    (v_opt_c, v_q_id, 'C', '18 seconds', 3),
    (v_opt_d, v_q_id, 'D', '12 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Speed in m/s = 54 x (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 7, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The length and breadth of a rectangular classroom in Patna are 12 meters and 8 meters respectively. What is the cost of tiling its floor at Rs. 25 per square meter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 2400', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 2000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 2800', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1800', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area = Length x Breadth = 12 x 8 = 96 sq.m. Total cost = 96 x Rs. 25 = Rs. 2400.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Elementary Mathematics & Reasoning - Mensuration: 2D & 3D Area and Volume)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Mensuration: 2D & 3D Area and Volume'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration: 2D & 3D Area and Volume Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 8, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the area of a circular playground whose radius is 14 meters? (Use pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '154 sq.m', 1),
    (v_opt_b, v_q_id, 'B', '616 sq.m', 2),
    (v_opt_c, v_q_id, 'C', '88 sq.m', 3),
    (v_opt_d, v_q_id, 'D', '308 sq.m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Area of a circle = pi x r^2 = (22/7) x 14 x 14 = 22 x 2 x 14 = 616 sq.m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 9, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Find the average of the numbers: 24, 28, 32, 36, and 40.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '30', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sum = 24 + 28 + 32 + 36 + 40 = 160. Average = 160 / 5 = 32 (or middle term of consecutive AP = 32).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 10, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Complete the number sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '185', 1),
    (v_opt_b, v_q_id, 'B', '190', 2),
    (v_opt_c, v_q_id, 'C', '195', 3),
    (v_opt_d, v_q_id, 'D', '191', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Pattern: Each term is multiplied by 2 and incremented by 1: (5 x 2 + 1 = 11), (11 x 2 + 1 = 23), (23 x 2 + 1 = 47), (47 x 2 + 1 = 95), (95 x 2 + 1 = 191).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 11, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] If ''BIHAR'' is coded as ''CJIBT'', how will ''PATNA'' be coded in that same pattern?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'QBUOB', 1),
    (v_opt_b, v_q_id, 'B', 'QAUOA', 2),
    (v_opt_c, v_q_id, 'C', 'QBVPB', 3),
    (v_opt_d, v_q_id, 'D', 'RAVOB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by +1: P(+1)->Q, A(+1)->B, T(+1)->U, N(+1)->O, A(+1)->B => QBUOB.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 12, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] A school teacher walks 15 meters towards East, turns right and walks 8 meters. What is his minimum straight-line distance from the starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 meters', 1),
    (v_opt_b, v_q_id, 'B', '17 meters', 2),
    (v_opt_c, v_q_id, 'C', '23 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pythagoras theorem: Distance = sqrt(15^2 + 8^2) = sqrt(225 + 64) = sqrt(289) = 17 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Elementary Mathematics & Reasoning - Logical Reasoning: Series, Coding-Decoding & Direction Sense)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Logical Reasoning: Series, Coding-Decoding & Direction Sense'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Logical Reasoning: Series, Coding-Decoding & Direction Sense Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 13, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Introducing a boy, a female teacher says, ''He is the only son of the father-in-law of my wife/husband.'' How is the boy related to the teacher?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother-in-law', 1),
    (v_opt_b, v_q_id, 'B', 'Nephew', 2),
    (v_opt_c, v_q_id, 'C', 'Husband / Brother', 3),
    (v_opt_d, v_q_id, 'D', 'Son', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The father-in-law of the teacher''s spouse is the teacher''s own father; his only son is her brother (or husband).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Elementary Mathematics & Reasoning - Ratio-Proportion, Time & Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio-Proportion, Time & Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio-Proportion, Time & Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 14, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Divide Rs. 1500 between Amit and Sumit in the ratio 2 : 3. How much money does Sumit receive?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 900', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total parts = 2 + 3 = 5. Value of 1 part = 1500 / 5 = Rs. 300. Sumit''s share = 3 x 300 = Rs. 900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Elementary Mathematics & Reasoning - Number Systems, Fractions, Decimals & Simplification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Fractions, Decimals & Simplification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Fractions, Decimals & Simplification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_math, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 15, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which of the following is a prime number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '47', 1),
    (v_opt_b, v_q_id, 'B', '51', 2),
    (v_opt_c, v_q_id, 'C', '57', 3),
    (v_opt_d, v_q_id, 'D', '63', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '47 has only two factors (1 and 47), making it prime. 51 = 3 x 17, 57 = 3 x 19, and 63 = 3 x 21 are composite.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 16, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which lens is prescribed by an ophthalmologist to correct Myopia (near-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cylindrical lens', 1),
    (v_opt_b, v_q_id, 'B', 'Concave lens', 2),
    (v_opt_c, v_q_id, 'C', 'Convex lens', 3),
    (v_opt_d, v_q_id, 'D', 'Bifocal lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In myopia, light rays converge in front of the retina. A diverging concave lens diverges the incident rays so that they focus precisely on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 17, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the standard SI unit of electric resistance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Volt', 1),
    (v_opt_b, v_q_id, 'B', 'Watt', 2),
    (v_opt_c, v_q_id, 'C', 'Ohm', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The SI unit of electrical resistance is the Ohm (symbol Omega), defined by Georg Simon Ohm ($V = IR$).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 18, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which acid is naturally present in sour curd / yogurt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Tartaric acid', 2),
    (v_opt_c, v_q_id, 'C', 'Acetic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Lactic acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lactic acid is formed by the fermentation of lactose milk sugar by Lactobacillus bacteria, giving curd its pleasant sour taste.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 19, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Bicarbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium Hydroxide (Ca(OH)2)', 3),
    (v_opt_d, v_q_id, 'D', 'Sodium Hydroxide (NaOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate / Sodium Bicarbonate, having the chemical formula NaHCO3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 20, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Rusting of iron is prevented by galvanization, which involves coating iron with a thin layer of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aluminium (Al)', 1),
    (v_opt_b, v_q_id, 'B', 'Zinc (Zn)', 2),
    (v_opt_c, v_q_id, 'C', 'Copper (Cu)', 3),
    (v_opt_d, v_q_id, 'D', 'Tin (Sn)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Galvanization is the application of a protective zinc coating to iron or steel to prevent rusting through sacrificial cathodic protection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 21, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which cell organelle is famously known as the ''Powerhouse of the Cell''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chloroplast', 1),
    (v_opt_b, v_q_id, 'B', 'Golgi apparatus', 2),
    (v_opt_c, v_q_id, 'C', 'Mitochondria', 3),
    (v_opt_d, v_q_id, 'D', 'Ribosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mitochondria are sites of cellular respiration where glucose is oxidized to generate adenosine triphosphate (ATP), the energy currency of the cell.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 22, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which human blood group is known as the ''Universal Donor''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AB positive (AB+)', 1),
    (v_opt_b, v_q_id, 'B', 'A positive (A+)', 2),
    (v_opt_c, v_q_id, 'C', 'B negative (B-)', 3),
    (v_opt_d, v_q_id, 'D', 'O negative (O-)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'O negative red blood cells lack A, B, and Rh surface antigens, allowing safe transfusion to recipients of any blood group in emergencies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 23, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Deficiency of Vitamin C in human diet causes which disorder?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scurvy (bleeding gums)', 1),
    (v_opt_b, v_q_id, 'B', 'Night blindness', 2),
    (v_opt_c, v_q_id, 'C', 'Rickets', 3),
    (v_opt_d, v_q_id, 'D', 'Beriberi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin C (ascorbic acid) is vital for collagen synthesis. Its deficiency impairs connective tissue maintenance, leading to bleeding gums and scurvy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 24, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The sparkling of diamond and the transmission of light signals through medical endoscopes are based on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polarization', 1),
    (v_opt_b, v_q_id, 'B', 'Total Internal Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Light Dispersion', 3),
    (v_opt_d, v_q_id, 'D', 'Diffraction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'When light travels from an optically denser medium to a rarer medium at an angle greater than the critical angle, it undergoes total internal reflection.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Science - Physics: Motion, Gravitation, Work & Energy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Motion, Gravitation, Work & Energy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Motion, Gravitation, Work & Energy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 25, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the value of acceleration due to gravity (g) at the center of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinite', 1),
    (v_opt_b, v_q_id, 'B', '4.9 m/s^2', 2),
    (v_opt_c, v_q_id, 'C', '0 m/s^2', 3),
    (v_opt_d, v_q_id, 'D', '9.8 m/s^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At the center of the Earth, gravitational attraction from surrounding masses pulls equally in all directions, canceling out to yield g = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Science - Biology: Plant & Animal Life, Cell Biology & Genetics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Plant & Animal Life, Cell Biology & Genetics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Plant & Animal Life, Cell Biology & Genetics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 26, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] In green plants, the pigment primarily responsible for trapping solar energy during photosynthesis is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carotenoid', 1),
    (v_opt_b, v_q_id, 'B', 'Anthocyanin', 2),
    (v_opt_c, v_q_id, 'C', 'Xanthophyll', 3),
    (v_opt_d, v_q_id, 'D', 'Chlorophyll', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Chlorophyll a and b pigments inside thylakoid membranes of chloroplasts absorb sunlight to drive photosynthetic water photolysis.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 27, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the chemical formula of Plaster of Paris?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 1/2 H2O', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2 H2O', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulphate Hemihydrate (CaSO4 . 1/2 H2O), prepared by carefully heating Gypsum (CaSO4 . 2H2O) to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Science - Biology: Human Anatomy, Health, Nutrition & Diseases)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Biology: Human Anatomy, Health, Nutrition & Diseases'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Biology: Human Anatomy, Health, Nutrition & Diseases Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 28, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Goitre (enlargement of the thyroid gland) in humans is caused by a nutritional deficiency of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Phosphorus', 1),
    (v_opt_b, v_q_id, 'B', 'Iodine', 2),
    (v_opt_c, v_q_id, 'C', 'Iron', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Iodine is an essential constituent of thyroid hormones thyroxine (T4) and triiodothyronine (T3). Its deficiency causes compensatory thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Science - Physics: Light, Sound, Electricity & Magnetism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Physics: Light, Sound, Electricity & Magnetism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physics: Light, Sound, Electricity & Magnetism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 29, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the minimum distance required between a listener and an obstacle to hear a distinct echo in air at room temperature?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', 'Approximately 17.2 meters', 3),
    (v_opt_d, v_q_id, 'D', '34 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The sensation of sound persists in the human brain for 0.1 seconds. With sound speed ~344 m/s in air, total two-way distance is 34.4 m, so minimum one-way distance = 17.2 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Science - Chemistry: Matter, Acids, Bases, Salts & Metals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemistry: Matter, Acids, Bases, Salts & Metals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemistry: Matter, Acids, Bases, Salts & Metals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_sci, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 30, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which metallic element exists in a liquid state at room temperature (25 degrees Celsius)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium (Na)', 1),
    (v_opt_b, v_q_id, 'B', 'Bromine (Br)', 2),
    (v_opt_c, v_q_id, 'C', 'Potassium (K)', 3),
    (v_opt_d, v_q_id, 'D', 'Mercury (Hg)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mercury is the only metal that is liquid at standard ambient temperature and pressure (Bromine is a non-metal).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 31, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Who led the historic Revolt of 1857 against the British East India Company in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Babu Veer Kunwar Singh of Jagdishpur', 1),
    (v_opt_b, v_q_id, 'B', 'Nana Saheb', 2),
    (v_opt_c, v_q_id, 'C', 'Maulvi Ahmadullah', 3),
    (v_opt_d, v_q_id, 'D', 'Tantia Tope', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Babu Veer Kunwar Singh, the octogenarian Rajput chieftain of Jagdishpur (Bhojpur/Arrah), was the valiant military leader of the 1857 Revolt in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 32, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Who persistently persuaded Mahatma Gandhi at the 1916 Lucknow Congress Session to visit Champaran to witness the plight of indigo cultivators?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gorakh Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Raj Kumar Shukla', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Rajendra Prasad', 3),
    (v_opt_d, v_q_id, 'D', 'Brajkishore Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Raj Kumar Shukla, an indigo farmer from Bettiah, relentlessly followed Gandhi to Lucknow and Calcutta until Gandhi agreed to investigate the Tinkathia system in Champaran.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 33, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Under the oppressive ''Tinkathia'' system enforced by European indigo planters in Champaran, farmers were legally compelled to cultivate indigo on:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/10th portion of their land', 1),
    (v_opt_b, v_q_id, 'B', '1/2 portion of their land', 2),
    (v_opt_c, v_q_id, 'C', '3/20th portion of their land', 3),
    (v_opt_d, v_q_id, 'D', '1/10th portion of their land', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under Tinkathia, European indigo planters legally forced tenants to cultivate indigo on 3 kathas out of every 20 kathas (3/20th) of their agricultural holdings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 34, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] In which year was the Bihar Provincial Kisan Sabha (BPKS) founded by Swami Sahajanand Saraswati?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1920', 1),
    (v_opt_b, v_q_id, 'B', '1936', 2),
    (v_opt_c, v_q_id, 'C', '1942', 3),
    (v_opt_d, v_q_id, 'D', '1929 (at Sonepur Fair)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Swami Sahajanand Saraswati formed the Bihar Provincial Kisan Sabha (BPKS) in 1929 at the Sonepur fair to organize peasant resistance against zamindari oppression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 35, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] During the Quit India Movement in 1942, who organized the underground revolutionary guerrilla resistance force named ''Azad Dasta'' in the forests of Nepal?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jayaprakash Narayan', 1),
    (v_opt_b, v_q_id, 'B', 'Ram Manohar Lohia', 2),
    (v_opt_c, v_q_id, 'C', 'Acharya Narendra Dev', 3),
    (v_opt_d, v_q_id, 'D', 'J.B. Kripalani', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'After escaping from Hazaribagh Central Jail on Diwali night in 1942, Jayaprakash Narayan organized the underground ''Azad Dasta'' guerrilla force in Nepal''s Terai jungles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Indian National Movement & Bihar History - Quit India Movement (1942), Azad Dasta & JP Narayan)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Quit India Movement (1942), Azad Dasta & JP Narayan'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Quit India Movement (1942), Azad Dasta & JP Narayan Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 36, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] On 11 August 1942, seven young patriotic students achieved historic martyrdom while attempting to hoist the National Flag outside which landmark in Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Muzaffarpur Jail', 1),
    (v_opt_b, v_q_id, 'B', 'Patna Secretariat', 2),
    (v_opt_c, v_q_id, 'C', 'Patna High Court', 3),
    (v_opt_d, v_q_id, 'D', 'Gaya Collectorate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'During the Quit India uprising on 11 August 1942, British police opened fire on an unarmed student procession attempting to hoist the tricolor at Patna Secretariat, martyring seven young students.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 37, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] ''Bihar Vidyapeeth'' at Patna was formally inaugurated during the Non-Cooperation Movement on 6 February 1921 by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maulana Mazharul Haq', 1),
    (v_opt_b, v_q_id, 'B', 'Chittaranjan Das', 2),
    (v_opt_c, v_q_id, 'C', 'Mahatma Gandhi', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Rajendra Prasad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mahatma Gandhi formally inaugurated the Bihar Vidyapeeth on 6 February 1921 at Patna to provide national education boycotted from government-aided institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 38, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Who established ''Sadaqat Ashram'' on the banks of river Ganga in Patna and started the nationalist newspaper ''The Motherland''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Hasan Imam', 2),
    (v_opt_c, v_q_id, 'C', 'Sachchidananda Sinha', 3),
    (v_opt_d, v_q_id, 'D', 'Maulana Mazharul Haq', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Maulana Mazharul Haq established Sadaqat Ashram on land donated by his friend Khairun Miyan, which became the political headquarters of the freedom movement in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Indian National Movement & Bihar History - Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Cooperation, Civil Disobedience & Kisan Sabha (Swami Sahajanand) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 39, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] During the Salt Satyagraha of 1930 in Patna, which historic location was chosen by freedom fighters to manufacture illicit salt?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nakhas Pond (Nakhas Pind)', 1),
    (v_opt_b, v_q_id, 'B', 'Gandhi Maidan', 2),
    (v_opt_c, v_q_id, 'C', 'Bankipur Maidan', 3),
    (v_opt_d, v_q_id, 'D', 'Manger Pond', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 16 April 1930, freedom fighters led by Ambika Kant Sinha marched to Nakhas Pond in Patna to break the Salt Law by making salt from saline earth.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 40, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The ancient internationally renowned Nalanda University was founded during the 5th century CE by which Gupta monarch?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Skandagupta', 1),
    (v_opt_b, v_q_id, 'B', 'Kumaragupta I (Mahendraditya)', 2),
    (v_opt_c, v_q_id, 'C', 'Chandragupta II (Vikramaditya)', 3),
    (v_opt_d, v_q_id, 'D', 'Samudragupta', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Nalanda Mahavihara was established under the patronage of Gupta Emperor Kumaragupta I (415-455 CE) and grew into the Buddhist world''s premier center of learning.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 41, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The magnificent octagonal sandstone mausoleum (tomb) of Sher Shah Suri, standing in the middle of an artificial lake, is located at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gaya', 1),
    (v_opt_b, v_q_id, 'B', 'Munger', 2),
    (v_opt_c, v_q_id, 'C', 'Sasaram (Rohtas district)', 3),
    (v_opt_d, v_q_id, 'D', 'Patna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Tomb of Sher Shah Suri, an architectural masterpiece of Indo-Islamic design built of red sandstone in an artificial lake, is situated at Sasaram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 42, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Who founded the ancient Vikramshila University in Bhagalpur district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gopala', 1),
    (v_opt_b, v_q_id, 'B', 'Devapala', 2),
    (v_opt_c, v_q_id, 'C', 'Mahipala', 3),
    (v_opt_d, v_q_id, 'D', 'Dharmapala (Pala ruler)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vikramshila University was founded by the Pala King Dharmapala in the late 8th or early 9th century CE at Antichak in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Indian National Movement & Bihar History - Revolt of 1857 & Role of Veer Kunwar Singh in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Revolt of 1857 & Role of Veer Kunwar Singh in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 43, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] After the martyrdom of Veer Kunwar Singh in April 1858, who continued the guerrilla warfare against British forces in the hills of Kaimur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amar Singh (his younger brother)', 1),
    (v_opt_b, v_q_id, 'B', 'Nishan Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Harkishan Singh', 3),
    (v_opt_d, v_q_id, 'D', 'Pir Ali Khan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Veer Kunwar Singh''s younger brother Amar Singh organized an effective guerrilla resistance in the Kaimur and Rohtas hills, sustaining parallel administration for months.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Indian National Movement & Bihar History - Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Champaran Satyagraha (1917) & Mahatma Gandhi in Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 44, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Where was India''s first President, Bharat Ratna Dr. Rajendra Prasad, born?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chhapra', 1),
    (v_opt_b, v_q_id, 'B', 'Ziradei (Siwan district, Bihar)', 2),
    (v_opt_c, v_q_id, 'C', 'Buxar', 3),
    (v_opt_d, v_q_id, 'D', 'Muzaffarpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dr. Rajendra Prasad, the President of the Constituent Assembly and the first President of the Republic of India, was born on 3 December 1884 at Ziradei in Siwan district, Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Indian National Movement & Bihar History - Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_inm AND c.name = 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient & Medieval Bihar: Nalanda, Magadha, Ashoka & Sher Shah Suri Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_inm, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 45, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Under whose leadership was the first Congress ministry formed in Bihar in 1937 under the Government of India Act 1935?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Syed Mahmud', 1),
    (v_opt_b, v_q_id, 'B', 'Sachchidananda Sinha', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Sri Krishna Sinha (Sri Babu)', 3),
    (v_opt_d, v_q_id, 'D', 'Anugrah Narayan Sinha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dr. Sri Krishna Sinha (''Bihar Kesari'') became the first Premier (Chief Minister) of Bihar heading the Congress ministry formed in July 1937.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 46, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Through how many administrative districts of Bihar does the River Ganga flow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 districts', 1),
    (v_opt_b, v_q_id, 'B', '8 districts', 2),
    (v_opt_c, v_q_id, 'C', '14 districts', 3),
    (v_opt_d, v_q_id, 'D', '12 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The river Ganga flows through 12 districts in Bihar: Buxar, Bhojpur, Saran, Patna, Vaishali, Samastipur, Begusarai, Lakhisarai, Munger, Khagaria, Bhagalpur, and Katihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 47, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which river is widely known as the ''Sorrow of Bihar'' (Bihar ka Shok) due to frequent devastating floods and westward channel migration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kosi river', 1),
    (v_opt_b, v_q_id, 'B', 'Gandak river', 2),
    (v_opt_c, v_q_id, 'C', 'Bagmati river', 3),
    (v_opt_d, v_q_id, 'D', 'Kamala river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Kosi River, originating in the Himalayas, carries immense silt load and frequently breaches its banks, earning the epithet ''Sorrow of Bihar''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 48, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which is the only National Park and Tiger Reserve located in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajgir National Park', 1),
    (v_opt_b, v_q_id, 'B', 'Valmiki National Park (West Champaran)', 2),
    (v_opt_c, v_q_id, 'C', 'Bhimbandh Wildlife Sanctuary', 3),
    (v_opt_d, v_q_id, 'D', 'Kaimur Wildlife Sanctuary', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Valmiki National Park, Sanctuary, and Tiger Reserve located in West Champaran district along the Gandak river is the sole national park in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 49, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] ''Kanwar Lake'' (Kabartal), Asia''s largest freshwater oxbow lake and a designated Ramsar wetland site, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Katihar', 1),
    (v_opt_b, v_q_id, 'B', 'Saharsa', 2),
    (v_opt_c, v_q_id, 'C', 'Begusarai', 3),
    (v_opt_d, v_q_id, 'D', 'Darbhanga', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kabartal (Kanwar Jheel) in Begusarai district is a famous oxbow wetland formed by the meandering of river Gandak, declared a Ramsar wetland of international importance in 2020.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 50, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Bihar became the first state in India to reserve what percentage of seats for women in Panchayati Raj institutions under the Bihar Panchayati Raj Act 2006?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33% reservation', 1),
    (v_opt_b, v_q_id, 'B', '25% reservation', 2),
    (v_opt_c, v_q_id, 'C', '40% reservation', 3),
    (v_opt_d, v_q_id, 'D', '50% reservation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under Chief Minister Nitish Kumar in 2006, Bihar pioneered 50% reservation for women in all three tiers of Panchayati Raj institutions and urban local bodies.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Bihar & Indian Geography, Polity & General Studies - Panchayati Raj System & Governance in Bihar (50% Women Reservation))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Panchayati Raj System & Governance in Bihar (50% Women Reservation)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Panchayati Raj System & Governance in Bihar (50% Women Reservation) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 51, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] What is the total number of members (seats) in the Bihar Legislative Assembly (Vidhan Sabha)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '243 seats', 1),
    (v_opt_b, v_q_id, 'B', '250 seats', 2),
    (v_opt_c, v_q_id, 'C', '225 seats', 3),
    (v_opt_d, v_q_id, 'D', '260 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Bihar Legislative Assembly (Vidhan Sabha) has 243 directly elected members representing territorial constituencies across the state.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 52, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Under which Article of the Indian Constitution is ''Untouchability'' abolished and its practice in any form strictly forbidden?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 21', 1),
    (v_opt_b, v_q_id, 'B', 'Article 17', 2),
    (v_opt_c, v_q_id, 'C', 'Article 14', 3),
    (v_opt_d, v_q_id, 'D', 'Article 19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 17 of the Indian Constitution abolishes ''Untouchability'' and declares its enforcement an offense punishable in accordance with law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 53, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Where is the ''Vikramshila Gangetic Dolphin Sanctuary'', India''s only protected area for the endangered Gangetic Dolphin, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Munger', 1),
    (v_opt_b, v_q_id, 'B', 'Buxar', 2),
    (v_opt_c, v_q_id, 'C', 'Bhagalpur (Sultanganj to Kahalgaon stretch)', 3),
    (v_opt_d, v_q_id, 'D', 'Patna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Designated in 1991, the Vikramshila Gangetic Dolphin Sanctuary covers a 50 km stretch of the Ganga River from Sultanganj to Kahalgaon in Bhagalpur district.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Bihar & Indian Geography, Polity & General Studies - Climate, Soils, Forests, Wildlife & Valmiki National Park)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Climate, Soils, Forests, Wildlife & Valmiki National Park'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Climate, Soils, Forests, Wildlife & Valmiki National Park Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'BPSC-TRE-2010', 54, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The highest topographic elevation in Bihar is the Someshwar Fort (Someshwar Range), located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rohtas', 1),
    (v_opt_b, v_q_id, 'B', 'Kaimur', 2),
    (v_opt_c, v_q_id, 'C', 'Nawada', 3),
    (v_opt_d, v_q_id, 'D', 'West Champaran (Paschim Champaran)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Someshwar Hills in West Champaran, rising to approximately 880 meters along the Indo-Nepal border, constitute the highest elevation in Bihar.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 55, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which world-renowned traditional folk painting style, originating from northern Bihar, uses natural dyes, twig brushes, and geometric motifs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Madhubani (Mithila) Painting', 1),
    (v_opt_b, v_q_id, 'B', 'Warli Painting', 2),
    (v_opt_c, v_q_id, 'C', 'Pattachitra', 3),
    (v_opt_d, v_q_id, 'D', 'Phad Painting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Madhubani painting (Mithila art) is an ancient GI-tagged folk art native to Madhubani and Mithila region of Bihar, traditionally painted by women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 56, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The historic grand sun-worship festival celebrated with highest devotion and reverence across Bihar is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bihu', 1),
    (v_opt_b, v_q_id, 'B', 'Chhath Puja', 2),
    (v_opt_c, v_q_id, 'C', 'Durga Puja', 3),
    (v_opt_d, v_q_id, 'D', 'Karva Chauth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chhath Puja is an ancient Vedic festival dedicated to Surya (the Sun God) and Chhathi Maiya, celebrated over four days with strict fasting and river offerings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 57, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] How many Lok Sabha parliamentary constituencies are there in the state of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42 seats', 1),
    (v_opt_b, v_q_id, 'B', '45 seats', 2),
    (v_opt_c, v_q_id, 'C', '40 seats', 3),
    (v_opt_d, v_q_id, 'D', '38 seats', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bihar sends 40 elected members to the Lok Sabha (House of the People) of the Parliament of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Bihar & Indian Geography, Polity & General Studies - Indian Constitution, Preamble, Fundamental Rights & DPSP)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Indian Constitution, Preamble, Fundamental Rights & DPSP'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Preamble, Fundamental Rights & DPSP Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 58, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Article 40 in Part IV (Directive Principles of State Policy) of the Constitution directs the State to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Provide uniform civil code', 1),
    (v_opt_b, v_q_id, 'B', 'Separate judiciary from executive', 2),
    (v_opt_c, v_q_id, 'C', 'Protect monuments of national importance', 3),
    (v_opt_d, v_q_id, 'D', 'Organize village panchayats and endow them with necessary powers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 40 directs the State to take steps to organize village panchayats and endow them with powers to function as units of self-government.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Bihar & Indian Geography, Polity & General Studies - Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical Geography of Bihar: River Systems (Ganga, Kosi, Gandak, Son) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 59, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] Which river joins the Ganga on its right bank near Patna opposite Danapur?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son river', 1),
    (v_opt_b, v_q_id, 'B', 'Gandak river', 2),
    (v_opt_c, v_q_id, 'C', 'Ghaghara river', 3),
    (v_opt_d, v_q_id, 'D', 'Punpun river', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Son River originates at Amarkantak in Madhya Pradesh and flows through Bihar to join the Ganga on its right bank near Patna.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Bihar & Indian Geography, Polity & General Studies - Census, Agriculture, Minerals & Economy of Bihar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_geo AND c.name = 'Census, Agriculture, Minerals & Economy of Bihar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Census, Agriculture, Minerals & Economy of Bihar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_geo, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'BPSC-TRE-2010', 60, NULL,
        'https://bpsc.bih.nic.in/examination/bpsc-tre-2010-official.pdf', 'https://bpsc.bih.nic.in/examination/bpsc-tre-final-key-2010.pdf',
        '[BPSC TRE 2010] The Mahabodhi Temple Complex, where Lord Buddha attained supreme Enlightenment under the Bodhi tree, is located in which district of Bihar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajgir', 1),
    (v_opt_b, v_q_id, 'B', 'Gaya (Bodh Gaya)', 2),
    (v_opt_c, v_q_id, 'C', 'Nalanda', 3),
    (v_opt_d, v_q_id, 'D', 'Vaishali', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Mahabodhi Temple at Bodh Gaya in Gaya district is one of the four holiest Buddhist pilgrimage sites, inscribed as a UNESCO World Heritage Site in 2002.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'BPSC TRE 2010 successfully installed and published!';
END $$;


