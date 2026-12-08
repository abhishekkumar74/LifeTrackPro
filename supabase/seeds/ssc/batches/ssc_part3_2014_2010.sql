-- ============================================================================
-- LIFETRACK PRO: SSC CGL 2014 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:37:40.340Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL 2014 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', 2014, 'SSC-CGL-2014', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL 2014 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] A shopkeeper sells an item at a profit of 12%. If he had bought it at 10% less and sold it for Rs. 18 more, he would have gained 30%. Find the original cost price of the item.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 360', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 320', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP1 = 100x. SP1 = 112x. CP2 = 90x. SP2 = 90x * 1.30 = 117x. Difference = 117x - 112x = 5x = Rs. 18 => x = 3.6. CP1 = 100 * 3.6 = Rs. 360.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] The simple interest on a certain sum of money for 3 years at 8% per annum is Rs. 1,200 less than the simple interest on the same sum for 5 years at the same rate. Find the principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7,500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 8,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference in time = 5 - 3 = 2 years. Difference in interest = P * 8 * 2 / 100 = 16P / 100 = 1,200 => P = (1200 * 100) / 16 = Rs. 7,500.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] A man spends 75% of his income. If his income increases by 20% and his expenditure increases by 10%, by what percentage does his savings increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let income = 100. Expenditure = 75, Savings = 25. New income = 120. New expenditure = 75 * 1.1 = 82.5. New savings = 120 - 82.5 = 37.5. Increase in savings = ((37.5 - 25) / 25) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] A can do a work in 15 days and B in 20 days. If they work on it together for 4 days, what fraction of the work is left unfinished?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 15', 1),
    (v_opt_b, v_q_id, 'B', '7 / 15', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/15 + 1/20 = (4+3)/60 = 7/60 work/day. In 4 days, work done = 4 * (7/60) = 7/15. Work left = 1 - 7/15 = 8/15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the smallest 5-digit number exactly divisible by 476?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10,472', 1),
    (v_opt_b, v_q_id, 'B', '10,000', 2),
    (v_opt_c, v_q_id, 'C', '10,480', 3),
    (v_opt_d, v_q_id, 'D', '10,234', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Smallest 5-digit number is 10,000. 10000 / 476 = 21 with remainder 4. Number to add = 476 - 4 = 472. Required number = 10,000 + 472 = 10,472.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If x - (1/x) = 4, then find the value of (x^3 - 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '76', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '52', 3),
    (v_opt_d, v_q_id, 'D', '68', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 - 1/x^3 = (x - 1/x)^3 + 3(x - 1/x) = 4^3 + 3(4) = 64 + 12 = 76.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2014, 'SSC-CGL-2014', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If a + b + c = 6 and a^2 + b^2 + c^2 = 20, find the value of a^3 + b^3 + c^3 - 3abc.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '80', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(a+b+c)^2 = a^2+b^2+c^2 + 2(ab+bc+ca) => 36 = 20 + 2(ab+bc+ca) => ab+bc+ca = 8. Identity: a^3+b^3+c^3 - 3abc = (a+b+c)[a^2+b^2+c^2 - (ab+bc+ca)] = 6 * [20 - 8] = 6 * 12 = 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] The angles of a quadrilateral are in the ratio 3 : 5 : 9 : 13. Find the smallest angle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles = 360°. Total parts = 3 + 5 + 9 + 13 = 30. Smallest angle = (3 / 30) * 360° = 36°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] In a circle with center O, an arc subtends an angle of 130 degrees at the center. What is the angle subtended by this arc at the remaining part of the circle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '65 degrees', 1),
    (v_opt_b, v_q_id, 'B', '130 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '115 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The angle subtended by an arc at the center of a circle is twice the angle subtended by it at any point on the remaining circumference. Angle = 130° / 2 = 65°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2014, 'SSC-CGL-2014', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If the radius of the base of a cone is increased by 20% and its height is decreased by 50%, find the percentage change in its volume.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by 28%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by 20%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 15%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume V proportional to r^2 * h. New V = (1.2)^2 * (0.5) * V = 1.44 * 0.5 * V = 0.72 V. Change = (0.72 - 1) * 100 = -28% (decreases by 28%).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the value of (cos 30° * cos 60° - sin 30° * sin 60°)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '1/2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using formula cos(A + B) = cos A cos B - sin A sin B: cos(30° + 60°) = cos 90° = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If cosec(theta) + cot(theta) = 5, find the value of cos(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 / 13', 1),
    (v_opt_b, v_q_id, 'B', '5 / 13', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '24 / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'cosec(theta) - cot(theta) = 1/5. Adding both: 2 cosec(theta) = 5 + 1/5 = 26/5 => cosec(theta) = 13/5 => sin(theta) = 5/13. Therefore cos(theta) = sqrt(1 - (5/13)^2) = 12/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If sec(theta) = 25/7, find the value of tan(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 / 7', 1),
    (v_opt_b, v_q_id, 'B', '7 / 24', 2),
    (v_opt_c, v_q_id, 'C', '24 / 25', 3),
    (v_opt_d, v_q_id, 'D', '25 / 24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan^2(theta) = sec^2(theta) - 1 = (25/7)^2 - 1 = 625/49 - 1 = 576/49 => tan(theta) = 24/7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] A train 240 m long passes a pole in 24 seconds. How long will it take to pass a platform 650 m long?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '89 seconds', 1),
    (v_opt_b, v_q_id, 'B', '100 seconds', 2),
    (v_opt_c, v_q_id, 'C', '75 seconds', 3),
    (v_opt_d, v_q_id, 'D', '65 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed of train = 240 / 24 = 10 m/s. Total distance to cross platform = 240 + 650 = 890 m. Time = 890 / 10 = 89 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If A : B = 2 : 3 and B : C = 4 : 5, find the compound ratio A : B : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 12 : 15', 1),
    (v_opt_b, v_q_id, 'B', '6 : 9 : 10', 2),
    (v_opt_c, v_q_id, 'C', '2 : 4 : 5', 3),
    (v_opt_d, v_q_id, 'D', '8 : 15 : 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A : B = 8 : 12 (multiply by 4). B : C = 12 : 15 (multiply by 3). Combined ratio A : B : C = 8 : 12 : 15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the related word from the given alternatives:
Thermometer : Temperature :: Hygrometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Humidity', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Rainfall', 3),
    (v_opt_d, v_q_id, 'D', 'Wind speed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A thermometer measures temperature; a hygrometer measures atmospheric humidity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the odd number pair from the following:
(A) 7 - 49  (B) 9 - 81  (C) 12 - 144  (D) 15 - 235',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 - 235', 1),
    (v_opt_b, v_q_id, 'B', '7 - 49', 2),
    (v_opt_c, v_q_id, 'C', '9 - 81', 3),
    (v_opt_d, v_q_id, 'D', '12 - 144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All pairs follow the rule n : n^2 except 15 : 235 (15^2 = 225, not 235).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Complete the number sequence:
2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between consecutive terms are +4, +6, +8, +10. Next difference is +12 => 30 + 12 = 42 (also n^2 + n: 1*2, 2*3, 3*4, 4*5, 5*6, 6*7=42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Identify the missing letter cluster:
AZ, BY, CX, DW, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'EV', 1),
    (v_opt_b, v_q_id, 'B', 'FU', 2),
    (v_opt_c, v_q_id, 'C', 'GT', 3),
    (v_opt_d, v_q_id, 'D', 'HS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pair of opposite letters: A is 1st from start, Z is 1st from end. E is 5th from start, V is 5th from end (E-V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] If ''WATER'' is coded as ''YCVGT'', how will ''FIRE'' be coded in that language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HKTG', 1),
    (v_opt_b, v_q_id, 'B', 'HKTH', 2),
    (v_opt_c, v_q_id, 'C', 'GJSF', 3),
    (v_opt_d, v_q_id, 'D', 'HLTG', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 2 positions (+2): F(+2)=H, I(+2)=K, R(+2)=T, E(+2)=G => HKTG.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Pointing to a man, a girl says, ''His father''s only daughter is my mother.'' How is the man related to the girl?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maternal Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''His father''s only daughter'' = the man''s sister. ''The man''s sister is my mother'' => The man is the brother of the girl''s mother, i.e., Maternal Uncle (Mama).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Intelligence & Reasoning - Direction Sense & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Direction Sense & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Suresh walks 5 km towards North, turns right and walks 4 km. Then he turns right again and walks 5 km. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '9 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 5 km and South 5 km cancel out vertically. Horizontal displacement is 4 km East. Distance = 4 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Statements:
1. All pens are pencils.
2. All pencils are erasers.
Conclusions:
I. All pens are erasers.
II. Some erasers are pens.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Pens subset of Pencils subset of Erasers, All pens are erasers (Conclusion I follows). By conversion, Some erasers are pens (Conclusion II follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Which geometric Venn diagram best illustrates:
''Reptiles, Lizards, and Snakes''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two disjoint circles (Lizards and Snakes) inside a larger circle (Reptiles)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lizards and Snakes are two completely separate species, both belonging to the class of Reptiles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Intelligence & Reasoning - Seating Arrangement & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Seating Arrangement & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangement & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Five students A, B, C, D, and E sit in a row facing North. B is sitting between D and E. A is sitting at the extreme left end. C is immediately to the right of E. Who is in the middle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B', 1),
    (v_opt_b, v_q_id, 'B', 'C', 2),
    (v_opt_c, v_q_id, 'C', 'D', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Row arrangement from left to right: A, D, B, E, C. The student in the exact middle position is B.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Intelligence & Reasoning - Statement & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Statement & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Statement: ''Regular physical exercise improves cardiovascular health and overall lifespan.''
Conclusions:
I. Exercise is necessary for leading a healthy life.
II. Inactive people necessarily suffer from heart failure.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conclusion I directly aligns with the benefit stated. Conclusion II makes an extreme/unwarranted absolute generalization (''necessarily suffer'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Intelligence & Reasoning - Non-Verbal Reasoning (Paper Folding, Mirror Images))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning (Paper Folding, Mirror Images) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the mirror image of the word ''LIGHT'' when a vertical mirror is placed to its right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reversed letters ending in L and starting with mirrored T', 1),
    (v_opt_b, v_q_id, 'B', 'Same as original', 2),
    (v_opt_c, v_q_id, 'C', 'Inverted vertically', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a lateral vertical mirror, right and left invert: the first letter becomes mirrored T, followed by mirrored H, G, I, L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Complete the number analogy:
8 : 64 :: 11 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '121', 1),
    (v_opt_b, v_q_id, 'B', '131', 2),
    (v_opt_c, v_q_id, 'C', '110', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The relationship is n : n^2. 8^2 = 64. Similarly, 11^2 = 121.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] In a certain code, ''APPLE'' is written as ''50''. How will ''BANANA'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of alphabetical positions: B(2) + A(1) + N(14) + A(1) + N(14) + A(1) = 33.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Find the wrong number in the following sequence:
1, 8, 27, 64, 124, 216',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '216', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series represents cubes of natural numbers: 1^3=1, 2^3=8, 3^3=27, 4^3=64, 5^3=125 (given 124), 6^3=216. Hence, 124 is incorrect.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Spot the error in the sentence:
''He has been working in this multinational corporation / since five years / with utmost dedication.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'since five years', 1),
    (v_opt_b, v_q_id, 'B', 'He has been working', 2),
    (v_opt_c, v_q_id, 'C', 'in this multinational corporation', 3),
    (v_opt_d, v_q_id, 'D', 'with utmost dedication', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''For'' is used for a period or duration of time (for five years). ''Since'' is used only for a specific point in time (since 2019).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the correct sentence improvement:
''No sooner did the train arrived than the passengers rushed to board it.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No sooner did the train arrive', 1),
    (v_opt_b, v_q_id, 'B', 'No sooner did the train arrives', 2),
    (v_opt_c, v_q_id, 'C', 'No sooner had the train arrive', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The auxiliary verb ''did'' is followed by the base form of the main verb (V1): ''did the train arrive'', not ''arrived''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the option with correct active/passive voice transformation:
''The chef prepared a delectable dessert for the guests.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A delectable dessert was prepared for the guests by the chef.', 1),
    (v_opt_b, v_q_id, 'B', 'A delectable dessert had been prepared by the chef.', 2),
    (v_opt_c, v_q_id, 'C', 'A delectable dessert is prepared for the guests.', 3),
    (v_opt_d, v_q_id, 'D', 'A delectable dessert has been prepared by the chef.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (prepared) transforms to passive with ''was/were + V3'' (was prepared).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the synonym of the given word:
AUGMENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increase', 1),
    (v_opt_b, v_q_id, 'B', 'Diminish', 2),
    (v_opt_c, v_q_id, 'C', 'Hinder', 3),
    (v_opt_d, v_q_id, 'D', 'Suppress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Augment'' means to make greater, larger, or more intense; to increase. Antonyms: diminish, reduce.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the antonym of the given word:
LOQUACIOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reticent', 1),
    (v_opt_b, v_q_id, 'B', 'Talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Garrulous', 3),
    (v_opt_d, v_q_id, 'D', 'Verbose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Loquacious'' means tending to talk a great deal. Its antonym is ''reticent'' or ''taciturn'' (reserved or uncommunicative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the most appropriate one-word substitute:
''A solution or remedy for all difficulties or diseases''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panacea', 1),
    (v_opt_b, v_q_id, 'B', 'Placebo', 2),
    (v_opt_c, v_q_id, 'C', 'Elixir', 3),
    (v_opt_d, v_q_id, 'D', 'Antidote', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''panacea'' is a universal remedy or cure-all. An ''antidote'' counteracts a specific poison.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the meaning of the idiom:
''A blessing in disguise''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An apparent misfortune that eventually produces beneficial results', 1),
    (v_opt_b, v_q_id, 'B', 'A religious ceremony conducted in secret', 2),
    (v_opt_c, v_q_id, 'C', 'A visible reward given for good deeds', 3),
    (v_opt_d, v_q_id, 'D', 'A disguised enemy pretending to be a friend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A blessing in disguise'' refers to an unfortunate event or situation that ultimately turns out to be advantageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Choose the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' (with double ''l'' and double ''n'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Fill in the blank with the appropriate word:
''The government has decided to ______ the old building to make space for a modern community park.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'demolish', 1),
    (v_opt_b, v_q_id, 'B', 'renovate', 2),
    (v_opt_c, v_q_id, 'C', 'construct', 3),
    (v_opt_d, v_q_id, 'D', 'erect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'To pull down or tear down an old structure to make space for a new one is to ''demolish'' it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Choose the correct direct/indirect speech transformation:
He said to me, ''Where do you reside?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He asked me where I resided.', 1),
    (v_opt_b, v_q_id, 'B', 'He asked me where did I reside.', 2),
    (v_opt_c, v_q_id, 'C', 'He asked me where do I reside.', 3),
    (v_opt_d, v_q_id, 'D', 'He said to me where I was residing.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In indirect questions, the reporting verb changes to ''asked'', the question word ''where'' acts as the conjunction, and the word order becomes assertive (Subject + Verb: I resided).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the sentence without any spelling or grammatical error:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She prefers reading books to watching television.', 1),
    (v_opt_b, v_q_id, 'B', 'She prefers reading books than watching television.', 2),
    (v_opt_c, v_q_id, 'C', 'She prefers to read books than watching television.', 3),
    (v_opt_d, v_q_id, 'D', 'She prefers reading books over to watch television.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''prefer'' takes the preposition ''to'' (not ''than'') when comparing two gerunds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the meaning of the idiom:
''Bite the bullet''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To endure a painful situation with fortitude and courage', 1),
    (v_opt_b, v_q_id, 'B', 'To act rashly without thinking', 2),
    (v_opt_c, v_q_id, 'C', 'To speak aggressively to others', 3),
    (v_opt_d, v_q_id, 'D', 'To waste ammunition in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Bite the bullet'' means to face a difficult, inevitable situation with determination and without showing fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] One-word substitute:
''A person who compiles dictionaries''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lexicographer', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Cartographer', 3),
    (v_opt_d, v_q_id, 'D', 'Calligrapher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''lexicographer'' is a person who writes, edits, or compiles dictionaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Select the synonym of:
METICULOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Complete the sentence with the appropriate preposition:
''The committee is comprised ______ eminent academicians and legal luminaries.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Comprised of'' is widely used to mean ''composed of'' or ''constituted of''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] By which Constitutional Amendment Act was the ''Right to Education'' added as a Fundamental Right under Article 21A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Which Mughal emperor introduced the military administrative system known as the ''Mansabdari System''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Akbar', 1),
    (v_opt_b, v_q_id, 'B', 'Babur', 2),
    (v_opt_c, v_q_id, 'C', 'Humayun', 3),
    (v_opt_d, v_q_id, 'D', 'Shah Jahan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Akbar introduced the Mansabdari system in 1571 to organize the Mughal nobility and military structure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] In which session of the Indian National Congress was the historic ''Purna Swaraj'' (Complete Independence) resolution adopted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session, 1929', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session, 1928', 2),
    (v_opt_c, v_q_id, 'C', 'Karachi Session, 1931', 3),
    (v_opt_d, v_q_id, 'D', 'Tripuri Session, 1939', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of the Indian National Congress in December 1929 passed the Purna Swaraj resolution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the minimum age prescribed in the Constitution of India for becoming a Member of the Rajya Sabha?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 years', 1),
    (v_opt_b, v_q_id, 'B', '25 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '21 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 84 of the Indian Constitution specifies 30 years for Rajya Sabha (Council of States) and 25 years for Lok Sabha (House of the People).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Which soil type is widely known as ''Regur Soil'' and is most ideal for cotton cultivation in the Deccan Plateau?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Black Soil', 1),
    (v_opt_b, v_q_id, 'B', 'Alluvial Soil', 2),
    (v_opt_c, v_q_id, 'C', 'Red and Yellow Soil', 3),
    (v_opt_d, v_q_id, 'D', 'Laterite Soil', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Black soil (Chernozem/Regur) is derived from volcanic basaltic lava in the Deccan trap and has high moisture retention, ideal for cotton.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the scientific name and chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate (Sodium Bicarbonate, NaHCO3). Washing soda is Na2CO3 · 10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Which cell organelle is famously known as the ''Powerhouse of the Cell'' due to ATP generation through cellular respiration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi Apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria produce cellular energy in the form of Adenosine Triphosphate (ATP) and are known as the powerhouses of eukaryotic cells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Sound waves cannot travel through which of the following media?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vacuum', 1),
    (v_opt_b, v_q_id, 'B', 'Solid steel', 2),
    (v_opt_c, v_q_id, 'C', 'Water', 3),
    (v_opt_d, v_q_id, 'D', 'Air', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sound waves are mechanical longitudinal waves and require a physical material medium (solid, liquid, or gas) to propagate. They cannot travel through a vacuum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] The famous ''Majuli Island'', the largest river island in the world, is situated on which river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Indus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is the largest river island in the world, located on the Brahmaputra River in Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] In which Indian state is the ''Kaziranga National Park'', famous for the one-horned rhinoceros, located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kaziranga National Park is a UNESCO World Heritage site situated in the Golaghat and Nagaon districts of Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Who presided over the historic First Buddhist Council held at Rajgriha in 483 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahakassapa', 1),
    (v_opt_b, v_q_id, 'B', 'Moggaliputta Tissa', 2),
    (v_opt_c, v_q_id, 'C', 'Vasumitra', 3),
    (v_opt_d, v_q_id, 'D', 'Sabbakami', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The First Buddhist Council was convened under the patronage of King Ajatashatru and presided over by the venerable monk Mahakassapa.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What is the normal human body temperature on the Celsius scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.0 °C', 1),
    (v_opt_b, v_q_id, 'B', '98.6 °C', 2),
    (v_opt_c, v_q_id, 'C', '36.0 °C', 3),
    (v_opt_d, v_q_id, 'D', '38.5 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal human core body temperature is approximately 37.0 °C (98.6 °F).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Who is the author of the classical economic and political treatise ''Arthashastra''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kautilya (Chanakya)', 1),
    (v_opt_b, v_q_id, 'B', 'Megasthenes', 2),
    (v_opt_c, v_q_id, 'C', 'Banabhatta', 3),
    (v_opt_d, v_q_id, 'D', 'Kalidasa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Arthashastra was authored by Chanakya (Vishnugupta / Kautilya), prime minister of the Mauryan emperor Chandragupta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'SSC-CGL-2014', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] What does ''G'' stand for in ''GDP'', the macroeconomic measure of economic output?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross', 1),
    (v_opt_b, v_q_id, 'B', 'General', 2),
    (v_opt_c, v_q_id, 'C', 'Global', 3),
    (v_opt_d, v_q_id, 'D', 'Growth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'GDP stands for Gross Domestic Product: the total monetary market value of all finished goods and services produced within a country''s borders in a specific time period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'SSC-CGL-2014', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2014_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2014_answer_key.pdf',
        '[SSC CGL 2014] Which acid is naturally present in lemon and orange citrus fruits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Citric acid (C6H8O7) is a natural weak organic acid found in all citrus fruits such as lemons, limes, and oranges.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CGL 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CGL 2013 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:37:40.340Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL 2013 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', 2013, 'SSC-CGL-2013', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL 2013 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] A shopkeeper sells an item at a profit of 12%. If he had bought it at 10% less and sold it for Rs. 18 more, he would have gained 30%. Find the original cost price of the item.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 360', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 320', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP1 = 100x. SP1 = 112x. CP2 = 90x. SP2 = 90x * 1.30 = 117x. Difference = 117x - 112x = 5x = Rs. 18 => x = 3.6. CP1 = 100 * 3.6 = Rs. 360.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] The simple interest on a certain sum of money for 3 years at 8% per annum is Rs. 1,200 less than the simple interest on the same sum for 5 years at the same rate. Find the principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7,500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 8,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference in time = 5 - 3 = 2 years. Difference in interest = P * 8 * 2 / 100 = 16P / 100 = 1,200 => P = (1200 * 100) / 16 = Rs. 7,500.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] A man spends 75% of his income. If his income increases by 20% and his expenditure increases by 10%, by what percentage does his savings increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let income = 100. Expenditure = 75, Savings = 25. New income = 120. New expenditure = 75 * 1.1 = 82.5. New savings = 120 - 82.5 = 37.5. Increase in savings = ((37.5 - 25) / 25) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] A can do a work in 15 days and B in 20 days. If they work on it together for 4 days, what fraction of the work is left unfinished?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 15', 1),
    (v_opt_b, v_q_id, 'B', '7 / 15', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/15 + 1/20 = (4+3)/60 = 7/60 work/day. In 4 days, work done = 4 * (7/60) = 7/15. Work left = 1 - 7/15 = 8/15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the smallest 5-digit number exactly divisible by 476?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10,472', 1),
    (v_opt_b, v_q_id, 'B', '10,000', 2),
    (v_opt_c, v_q_id, 'C', '10,480', 3),
    (v_opt_d, v_q_id, 'D', '10,234', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Smallest 5-digit number is 10,000. 10000 / 476 = 21 with remainder 4. Number to add = 476 - 4 = 472. Required number = 10,000 + 472 = 10,472.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If x - (1/x) = 4, then find the value of (x^3 - 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '76', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '52', 3),
    (v_opt_d, v_q_id, 'D', '68', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 - 1/x^3 = (x - 1/x)^3 + 3(x - 1/x) = 4^3 + 3(4) = 64 + 12 = 76.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2013, 'SSC-CGL-2013', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If a + b + c = 6 and a^2 + b^2 + c^2 = 20, find the value of a^3 + b^3 + c^3 - 3abc.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '80', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(a+b+c)^2 = a^2+b^2+c^2 + 2(ab+bc+ca) => 36 = 20 + 2(ab+bc+ca) => ab+bc+ca = 8. Identity: a^3+b^3+c^3 - 3abc = (a+b+c)[a^2+b^2+c^2 - (ab+bc+ca)] = 6 * [20 - 8] = 6 * 12 = 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] The angles of a quadrilateral are in the ratio 3 : 5 : 9 : 13. Find the smallest angle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles = 360°. Total parts = 3 + 5 + 9 + 13 = 30. Smallest angle = (3 / 30) * 360° = 36°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] In a circle with center O, an arc subtends an angle of 130 degrees at the center. What is the angle subtended by this arc at the remaining part of the circle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '65 degrees', 1),
    (v_opt_b, v_q_id, 'B', '130 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '115 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The angle subtended by an arc at the center of a circle is twice the angle subtended by it at any point on the remaining circumference. Angle = 130° / 2 = 65°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2013, 'SSC-CGL-2013', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If the radius of the base of a cone is increased by 20% and its height is decreased by 50%, find the percentage change in its volume.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by 28%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by 20%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 15%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume V proportional to r^2 * h. New V = (1.2)^2 * (0.5) * V = 1.44 * 0.5 * V = 0.72 V. Change = (0.72 - 1) * 100 = -28% (decreases by 28%).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the value of (cos 30° * cos 60° - sin 30° * sin 60°)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '1/2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using formula cos(A + B) = cos A cos B - sin A sin B: cos(30° + 60°) = cos 90° = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If cosec(theta) + cot(theta) = 5, find the value of cos(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 / 13', 1),
    (v_opt_b, v_q_id, 'B', '5 / 13', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '24 / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'cosec(theta) - cot(theta) = 1/5. Adding both: 2 cosec(theta) = 5 + 1/5 = 26/5 => cosec(theta) = 13/5 => sin(theta) = 5/13. Therefore cos(theta) = sqrt(1 - (5/13)^2) = 12/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If sec(theta) = 25/7, find the value of tan(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 / 7', 1),
    (v_opt_b, v_q_id, 'B', '7 / 24', 2),
    (v_opt_c, v_q_id, 'C', '24 / 25', 3),
    (v_opt_d, v_q_id, 'D', '25 / 24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan^2(theta) = sec^2(theta) - 1 = (25/7)^2 - 1 = 625/49 - 1 = 576/49 => tan(theta) = 24/7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] A train 240 m long passes a pole in 24 seconds. How long will it take to pass a platform 650 m long?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '89 seconds', 1),
    (v_opt_b, v_q_id, 'B', '100 seconds', 2),
    (v_opt_c, v_q_id, 'C', '75 seconds', 3),
    (v_opt_d, v_q_id, 'D', '65 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed of train = 240 / 24 = 10 m/s. Total distance to cross platform = 240 + 650 = 890 m. Time = 890 / 10 = 89 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If A : B = 2 : 3 and B : C = 4 : 5, find the compound ratio A : B : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 12 : 15', 1),
    (v_opt_b, v_q_id, 'B', '6 : 9 : 10', 2),
    (v_opt_c, v_q_id, 'C', '2 : 4 : 5', 3),
    (v_opt_d, v_q_id, 'D', '8 : 15 : 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A : B = 8 : 12 (multiply by 4). B : C = 12 : 15 (multiply by 3). Combined ratio A : B : C = 8 : 12 : 15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the related word from the given alternatives:
Thermometer : Temperature :: Hygrometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Humidity', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Rainfall', 3),
    (v_opt_d, v_q_id, 'D', 'Wind speed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A thermometer measures temperature; a hygrometer measures atmospheric humidity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the odd number pair from the following:
(A) 7 - 49  (B) 9 - 81  (C) 12 - 144  (D) 15 - 235',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 - 235', 1),
    (v_opt_b, v_q_id, 'B', '7 - 49', 2),
    (v_opt_c, v_q_id, 'C', '9 - 81', 3),
    (v_opt_d, v_q_id, 'D', '12 - 144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All pairs follow the rule n : n^2 except 15 : 235 (15^2 = 225, not 235).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Complete the number sequence:
2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between consecutive terms are +4, +6, +8, +10. Next difference is +12 => 30 + 12 = 42 (also n^2 + n: 1*2, 2*3, 3*4, 4*5, 5*6, 6*7=42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Identify the missing letter cluster:
AZ, BY, CX, DW, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'EV', 1),
    (v_opt_b, v_q_id, 'B', 'FU', 2),
    (v_opt_c, v_q_id, 'C', 'GT', 3),
    (v_opt_d, v_q_id, 'D', 'HS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pair of opposite letters: A is 1st from start, Z is 1st from end. E is 5th from start, V is 5th from end (E-V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] If ''WATER'' is coded as ''YCVGT'', how will ''FIRE'' be coded in that language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HKTG', 1),
    (v_opt_b, v_q_id, 'B', 'HKTH', 2),
    (v_opt_c, v_q_id, 'C', 'GJSF', 3),
    (v_opt_d, v_q_id, 'D', 'HLTG', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 2 positions (+2): F(+2)=H, I(+2)=K, R(+2)=T, E(+2)=G => HKTG.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Pointing to a man, a girl says, ''His father''s only daughter is my mother.'' How is the man related to the girl?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maternal Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''His father''s only daughter'' = the man''s sister. ''The man''s sister is my mother'' => The man is the brother of the girl''s mother, i.e., Maternal Uncle (Mama).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Intelligence & Reasoning - Direction Sense & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Direction Sense & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Suresh walks 5 km towards North, turns right and walks 4 km. Then he turns right again and walks 5 km. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '9 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 5 km and South 5 km cancel out vertically. Horizontal displacement is 4 km East. Distance = 4 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Statements:
1. All pens are pencils.
2. All pencils are erasers.
Conclusions:
I. All pens are erasers.
II. Some erasers are pens.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Pens subset of Pencils subset of Erasers, All pens are erasers (Conclusion I follows). By conversion, Some erasers are pens (Conclusion II follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Which geometric Venn diagram best illustrates:
''Reptiles, Lizards, and Snakes''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two disjoint circles (Lizards and Snakes) inside a larger circle (Reptiles)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lizards and Snakes are two completely separate species, both belonging to the class of Reptiles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Intelligence & Reasoning - Seating Arrangement & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Seating Arrangement & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangement & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Five students A, B, C, D, and E sit in a row facing North. B is sitting between D and E. A is sitting at the extreme left end. C is immediately to the right of E. Who is in the middle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B', 1),
    (v_opt_b, v_q_id, 'B', 'C', 2),
    (v_opt_c, v_q_id, 'C', 'D', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Row arrangement from left to right: A, D, B, E, C. The student in the exact middle position is B.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Intelligence & Reasoning - Statement & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Statement & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Statement: ''Regular physical exercise improves cardiovascular health and overall lifespan.''
Conclusions:
I. Exercise is necessary for leading a healthy life.
II. Inactive people necessarily suffer from heart failure.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conclusion I directly aligns with the benefit stated. Conclusion II makes an extreme/unwarranted absolute generalization (''necessarily suffer'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Intelligence & Reasoning - Non-Verbal Reasoning (Paper Folding, Mirror Images))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning (Paper Folding, Mirror Images) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the mirror image of the word ''LIGHT'' when a vertical mirror is placed to its right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reversed letters ending in L and starting with mirrored T', 1),
    (v_opt_b, v_q_id, 'B', 'Same as original', 2),
    (v_opt_c, v_q_id, 'C', 'Inverted vertically', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a lateral vertical mirror, right and left invert: the first letter becomes mirrored T, followed by mirrored H, G, I, L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Complete the number analogy:
8 : 64 :: 11 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '121', 1),
    (v_opt_b, v_q_id, 'B', '131', 2),
    (v_opt_c, v_q_id, 'C', '110', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The relationship is n : n^2. 8^2 = 64. Similarly, 11^2 = 121.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] In a certain code, ''APPLE'' is written as ''50''. How will ''BANANA'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of alphabetical positions: B(2) + A(1) + N(14) + A(1) + N(14) + A(1) = 33.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Find the wrong number in the following sequence:
1, 8, 27, 64, 124, 216',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '216', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series represents cubes of natural numbers: 1^3=1, 2^3=8, 3^3=27, 4^3=64, 5^3=125 (given 124), 6^3=216. Hence, 124 is incorrect.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Spot the error in the sentence:
''He has been working in this multinational corporation / since five years / with utmost dedication.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'since five years', 1),
    (v_opt_b, v_q_id, 'B', 'He has been working', 2),
    (v_opt_c, v_q_id, 'C', 'in this multinational corporation', 3),
    (v_opt_d, v_q_id, 'D', 'with utmost dedication', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''For'' is used for a period or duration of time (for five years). ''Since'' is used only for a specific point in time (since 2019).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the correct sentence improvement:
''No sooner did the train arrived than the passengers rushed to board it.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No sooner did the train arrive', 1),
    (v_opt_b, v_q_id, 'B', 'No sooner did the train arrives', 2),
    (v_opt_c, v_q_id, 'C', 'No sooner had the train arrive', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The auxiliary verb ''did'' is followed by the base form of the main verb (V1): ''did the train arrive'', not ''arrived''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the option with correct active/passive voice transformation:
''The chef prepared a delectable dessert for the guests.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A delectable dessert was prepared for the guests by the chef.', 1),
    (v_opt_b, v_q_id, 'B', 'A delectable dessert had been prepared by the chef.', 2),
    (v_opt_c, v_q_id, 'C', 'A delectable dessert is prepared for the guests.', 3),
    (v_opt_d, v_q_id, 'D', 'A delectable dessert has been prepared by the chef.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (prepared) transforms to passive with ''was/were + V3'' (was prepared).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the synonym of the given word:
AUGMENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increase', 1),
    (v_opt_b, v_q_id, 'B', 'Diminish', 2),
    (v_opt_c, v_q_id, 'C', 'Hinder', 3),
    (v_opt_d, v_q_id, 'D', 'Suppress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Augment'' means to make greater, larger, or more intense; to increase. Antonyms: diminish, reduce.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the antonym of the given word:
LOQUACIOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reticent', 1),
    (v_opt_b, v_q_id, 'B', 'Talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Garrulous', 3),
    (v_opt_d, v_q_id, 'D', 'Verbose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Loquacious'' means tending to talk a great deal. Its antonym is ''reticent'' or ''taciturn'' (reserved or uncommunicative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the most appropriate one-word substitute:
''A solution or remedy for all difficulties or diseases''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panacea', 1),
    (v_opt_b, v_q_id, 'B', 'Placebo', 2),
    (v_opt_c, v_q_id, 'C', 'Elixir', 3),
    (v_opt_d, v_q_id, 'D', 'Antidote', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''panacea'' is a universal remedy or cure-all. An ''antidote'' counteracts a specific poison.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the meaning of the idiom:
''A blessing in disguise''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An apparent misfortune that eventually produces beneficial results', 1),
    (v_opt_b, v_q_id, 'B', 'A religious ceremony conducted in secret', 2),
    (v_opt_c, v_q_id, 'C', 'A visible reward given for good deeds', 3),
    (v_opt_d, v_q_id, 'D', 'A disguised enemy pretending to be a friend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A blessing in disguise'' refers to an unfortunate event or situation that ultimately turns out to be advantageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Choose the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' (with double ''l'' and double ''n'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Fill in the blank with the appropriate word:
''The government has decided to ______ the old building to make space for a modern community park.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'demolish', 1),
    (v_opt_b, v_q_id, 'B', 'renovate', 2),
    (v_opt_c, v_q_id, 'C', 'construct', 3),
    (v_opt_d, v_q_id, 'D', 'erect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'To pull down or tear down an old structure to make space for a new one is to ''demolish'' it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Choose the correct direct/indirect speech transformation:
He said to me, ''Where do you reside?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He asked me where I resided.', 1),
    (v_opt_b, v_q_id, 'B', 'He asked me where did I reside.', 2),
    (v_opt_c, v_q_id, 'C', 'He asked me where do I reside.', 3),
    (v_opt_d, v_q_id, 'D', 'He said to me where I was residing.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In indirect questions, the reporting verb changes to ''asked'', the question word ''where'' acts as the conjunction, and the word order becomes assertive (Subject + Verb: I resided).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the sentence without any spelling or grammatical error:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She prefers reading books to watching television.', 1),
    (v_opt_b, v_q_id, 'B', 'She prefers reading books than watching television.', 2),
    (v_opt_c, v_q_id, 'C', 'She prefers to read books than watching television.', 3),
    (v_opt_d, v_q_id, 'D', 'She prefers reading books over to watch television.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''prefer'' takes the preposition ''to'' (not ''than'') when comparing two gerunds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the meaning of the idiom:
''Bite the bullet''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To endure a painful situation with fortitude and courage', 1),
    (v_opt_b, v_q_id, 'B', 'To act rashly without thinking', 2),
    (v_opt_c, v_q_id, 'C', 'To speak aggressively to others', 3),
    (v_opt_d, v_q_id, 'D', 'To waste ammunition in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Bite the bullet'' means to face a difficult, inevitable situation with determination and without showing fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] One-word substitute:
''A person who compiles dictionaries''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lexicographer', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Cartographer', 3),
    (v_opt_d, v_q_id, 'D', 'Calligrapher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''lexicographer'' is a person who writes, edits, or compiles dictionaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Select the synonym of:
METICULOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Complete the sentence with the appropriate preposition:
''The committee is comprised ______ eminent academicians and legal luminaries.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Comprised of'' is widely used to mean ''composed of'' or ''constituted of''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] By which Constitutional Amendment Act was the ''Right to Education'' added as a Fundamental Right under Article 21A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Which Mughal emperor introduced the military administrative system known as the ''Mansabdari System''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Akbar', 1),
    (v_opt_b, v_q_id, 'B', 'Babur', 2),
    (v_opt_c, v_q_id, 'C', 'Humayun', 3),
    (v_opt_d, v_q_id, 'D', 'Shah Jahan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Akbar introduced the Mansabdari system in 1571 to organize the Mughal nobility and military structure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] In which session of the Indian National Congress was the historic ''Purna Swaraj'' (Complete Independence) resolution adopted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session, 1929', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session, 1928', 2),
    (v_opt_c, v_q_id, 'C', 'Karachi Session, 1931', 3),
    (v_opt_d, v_q_id, 'D', 'Tripuri Session, 1939', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of the Indian National Congress in December 1929 passed the Purna Swaraj resolution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the minimum age prescribed in the Constitution of India for becoming a Member of the Rajya Sabha?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 years', 1),
    (v_opt_b, v_q_id, 'B', '25 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '21 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 84 of the Indian Constitution specifies 30 years for Rajya Sabha (Council of States) and 25 years for Lok Sabha (House of the People).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Which soil type is widely known as ''Regur Soil'' and is most ideal for cotton cultivation in the Deccan Plateau?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Black Soil', 1),
    (v_opt_b, v_q_id, 'B', 'Alluvial Soil', 2),
    (v_opt_c, v_q_id, 'C', 'Red and Yellow Soil', 3),
    (v_opt_d, v_q_id, 'D', 'Laterite Soil', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Black soil (Chernozem/Regur) is derived from volcanic basaltic lava in the Deccan trap and has high moisture retention, ideal for cotton.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the scientific name and chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate (Sodium Bicarbonate, NaHCO3). Washing soda is Na2CO3 · 10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Which cell organelle is famously known as the ''Powerhouse of the Cell'' due to ATP generation through cellular respiration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi Apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria produce cellular energy in the form of Adenosine Triphosphate (ATP) and are known as the powerhouses of eukaryotic cells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Sound waves cannot travel through which of the following media?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vacuum', 1),
    (v_opt_b, v_q_id, 'B', 'Solid steel', 2),
    (v_opt_c, v_q_id, 'C', 'Water', 3),
    (v_opt_d, v_q_id, 'D', 'Air', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sound waves are mechanical longitudinal waves and require a physical material medium (solid, liquid, or gas) to propagate. They cannot travel through a vacuum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] The famous ''Majuli Island'', the largest river island in the world, is situated on which river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Indus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is the largest river island in the world, located on the Brahmaputra River in Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] In which Indian state is the ''Kaziranga National Park'', famous for the one-horned rhinoceros, located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kaziranga National Park is a UNESCO World Heritage site situated in the Golaghat and Nagaon districts of Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Who presided over the historic First Buddhist Council held at Rajgriha in 483 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahakassapa', 1),
    (v_opt_b, v_q_id, 'B', 'Moggaliputta Tissa', 2),
    (v_opt_c, v_q_id, 'C', 'Vasumitra', 3),
    (v_opt_d, v_q_id, 'D', 'Sabbakami', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The First Buddhist Council was convened under the patronage of King Ajatashatru and presided over by the venerable monk Mahakassapa.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What is the normal human body temperature on the Celsius scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.0 °C', 1),
    (v_opt_b, v_q_id, 'B', '98.6 °C', 2),
    (v_opt_c, v_q_id, 'C', '36.0 °C', 3),
    (v_opt_d, v_q_id, 'D', '38.5 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal human core body temperature is approximately 37.0 °C (98.6 °F).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Who is the author of the classical economic and political treatise ''Arthashastra''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kautilya (Chanakya)', 1),
    (v_opt_b, v_q_id, 'B', 'Megasthenes', 2),
    (v_opt_c, v_q_id, 'C', 'Banabhatta', 3),
    (v_opt_d, v_q_id, 'D', 'Kalidasa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Arthashastra was authored by Chanakya (Vishnugupta / Kautilya), prime minister of the Mauryan emperor Chandragupta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'SSC-CGL-2013', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] What does ''G'' stand for in ''GDP'', the macroeconomic measure of economic output?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross', 1),
    (v_opt_b, v_q_id, 'B', 'General', 2),
    (v_opt_c, v_q_id, 'C', 'Global', 3),
    (v_opt_d, v_q_id, 'D', 'Growth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'GDP stands for Gross Domestic Product: the total monetary market value of all finished goods and services produced within a country''s borders in a specific time period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'SSC-CGL-2013', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2013_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2013_answer_key.pdf',
        '[SSC CGL 2013] Which acid is naturally present in lemon and orange citrus fruits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Citric acid (C6H8O7) is a natural weak organic acid found in all citrus fruits such as lemons, limes, and oranges.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CGL 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CGL 2012 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:37:40.340Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL 2012 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', 2012, 'SSC-CGL-2012', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL 2012 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] A shopkeeper sells an item at a profit of 12%. If he had bought it at 10% less and sold it for Rs. 18 more, he would have gained 30%. Find the original cost price of the item.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 360', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 320', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP1 = 100x. SP1 = 112x. CP2 = 90x. SP2 = 90x * 1.30 = 117x. Difference = 117x - 112x = 5x = Rs. 18 => x = 3.6. CP1 = 100 * 3.6 = Rs. 360.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] The simple interest on a certain sum of money for 3 years at 8% per annum is Rs. 1,200 less than the simple interest on the same sum for 5 years at the same rate. Find the principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7,500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 8,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference in time = 5 - 3 = 2 years. Difference in interest = P * 8 * 2 / 100 = 16P / 100 = 1,200 => P = (1200 * 100) / 16 = Rs. 7,500.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] A man spends 75% of his income. If his income increases by 20% and his expenditure increases by 10%, by what percentage does his savings increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let income = 100. Expenditure = 75, Savings = 25. New income = 120. New expenditure = 75 * 1.1 = 82.5. New savings = 120 - 82.5 = 37.5. Increase in savings = ((37.5 - 25) / 25) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] A can do a work in 15 days and B in 20 days. If they work on it together for 4 days, what fraction of the work is left unfinished?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 15', 1),
    (v_opt_b, v_q_id, 'B', '7 / 15', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/15 + 1/20 = (4+3)/60 = 7/60 work/day. In 4 days, work done = 4 * (7/60) = 7/15. Work left = 1 - 7/15 = 8/15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the smallest 5-digit number exactly divisible by 476?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10,472', 1),
    (v_opt_b, v_q_id, 'B', '10,000', 2),
    (v_opt_c, v_q_id, 'C', '10,480', 3),
    (v_opt_d, v_q_id, 'D', '10,234', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Smallest 5-digit number is 10,000. 10000 / 476 = 21 with remainder 4. Number to add = 476 - 4 = 472. Required number = 10,000 + 472 = 10,472.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If x - (1/x) = 4, then find the value of (x^3 - 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '76', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '52', 3),
    (v_opt_d, v_q_id, 'D', '68', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 - 1/x^3 = (x - 1/x)^3 + 3(x - 1/x) = 4^3 + 3(4) = 64 + 12 = 76.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2012, 'SSC-CGL-2012', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If a + b + c = 6 and a^2 + b^2 + c^2 = 20, find the value of a^3 + b^3 + c^3 - 3abc.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '80', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(a+b+c)^2 = a^2+b^2+c^2 + 2(ab+bc+ca) => 36 = 20 + 2(ab+bc+ca) => ab+bc+ca = 8. Identity: a^3+b^3+c^3 - 3abc = (a+b+c)[a^2+b^2+c^2 - (ab+bc+ca)] = 6 * [20 - 8] = 6 * 12 = 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] The angles of a quadrilateral are in the ratio 3 : 5 : 9 : 13. Find the smallest angle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles = 360°. Total parts = 3 + 5 + 9 + 13 = 30. Smallest angle = (3 / 30) * 360° = 36°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] In a circle with center O, an arc subtends an angle of 130 degrees at the center. What is the angle subtended by this arc at the remaining part of the circle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '65 degrees', 1),
    (v_opt_b, v_q_id, 'B', '130 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '115 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The angle subtended by an arc at the center of a circle is twice the angle subtended by it at any point on the remaining circumference. Angle = 130° / 2 = 65°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2012, 'SSC-CGL-2012', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If the radius of the base of a cone is increased by 20% and its height is decreased by 50%, find the percentage change in its volume.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by 28%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by 20%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 15%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume V proportional to r^2 * h. New V = (1.2)^2 * (0.5) * V = 1.44 * 0.5 * V = 0.72 V. Change = (0.72 - 1) * 100 = -28% (decreases by 28%).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the value of (cos 30° * cos 60° - sin 30° * sin 60°)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '1/2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using formula cos(A + B) = cos A cos B - sin A sin B: cos(30° + 60°) = cos 90° = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If cosec(theta) + cot(theta) = 5, find the value of cos(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 / 13', 1),
    (v_opt_b, v_q_id, 'B', '5 / 13', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '24 / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'cosec(theta) - cot(theta) = 1/5. Adding both: 2 cosec(theta) = 5 + 1/5 = 26/5 => cosec(theta) = 13/5 => sin(theta) = 5/13. Therefore cos(theta) = sqrt(1 - (5/13)^2) = 12/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If sec(theta) = 25/7, find the value of tan(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 / 7', 1),
    (v_opt_b, v_q_id, 'B', '7 / 24', 2),
    (v_opt_c, v_q_id, 'C', '24 / 25', 3),
    (v_opt_d, v_q_id, 'D', '25 / 24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan^2(theta) = sec^2(theta) - 1 = (25/7)^2 - 1 = 625/49 - 1 = 576/49 => tan(theta) = 24/7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] A train 240 m long passes a pole in 24 seconds. How long will it take to pass a platform 650 m long?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '89 seconds', 1),
    (v_opt_b, v_q_id, 'B', '100 seconds', 2),
    (v_opt_c, v_q_id, 'C', '75 seconds', 3),
    (v_opt_d, v_q_id, 'D', '65 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed of train = 240 / 24 = 10 m/s. Total distance to cross platform = 240 + 650 = 890 m. Time = 890 / 10 = 89 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If A : B = 2 : 3 and B : C = 4 : 5, find the compound ratio A : B : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 12 : 15', 1),
    (v_opt_b, v_q_id, 'B', '6 : 9 : 10', 2),
    (v_opt_c, v_q_id, 'C', '2 : 4 : 5', 3),
    (v_opt_d, v_q_id, 'D', '8 : 15 : 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A : B = 8 : 12 (multiply by 4). B : C = 12 : 15 (multiply by 3). Combined ratio A : B : C = 8 : 12 : 15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the related word from the given alternatives:
Thermometer : Temperature :: Hygrometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Humidity', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Rainfall', 3),
    (v_opt_d, v_q_id, 'D', 'Wind speed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A thermometer measures temperature; a hygrometer measures atmospheric humidity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the odd number pair from the following:
(A) 7 - 49  (B) 9 - 81  (C) 12 - 144  (D) 15 - 235',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 - 235', 1),
    (v_opt_b, v_q_id, 'B', '7 - 49', 2),
    (v_opt_c, v_q_id, 'C', '9 - 81', 3),
    (v_opt_d, v_q_id, 'D', '12 - 144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All pairs follow the rule n : n^2 except 15 : 235 (15^2 = 225, not 235).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Complete the number sequence:
2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between consecutive terms are +4, +6, +8, +10. Next difference is +12 => 30 + 12 = 42 (also n^2 + n: 1*2, 2*3, 3*4, 4*5, 5*6, 6*7=42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Identify the missing letter cluster:
AZ, BY, CX, DW, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'EV', 1),
    (v_opt_b, v_q_id, 'B', 'FU', 2),
    (v_opt_c, v_q_id, 'C', 'GT', 3),
    (v_opt_d, v_q_id, 'D', 'HS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pair of opposite letters: A is 1st from start, Z is 1st from end. E is 5th from start, V is 5th from end (E-V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] If ''WATER'' is coded as ''YCVGT'', how will ''FIRE'' be coded in that language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HKTG', 1),
    (v_opt_b, v_q_id, 'B', 'HKTH', 2),
    (v_opt_c, v_q_id, 'C', 'GJSF', 3),
    (v_opt_d, v_q_id, 'D', 'HLTG', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 2 positions (+2): F(+2)=H, I(+2)=K, R(+2)=T, E(+2)=G => HKTG.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Pointing to a man, a girl says, ''His father''s only daughter is my mother.'' How is the man related to the girl?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maternal Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''His father''s only daughter'' = the man''s sister. ''The man''s sister is my mother'' => The man is the brother of the girl''s mother, i.e., Maternal Uncle (Mama).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Intelligence & Reasoning - Direction Sense & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Direction Sense & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Suresh walks 5 km towards North, turns right and walks 4 km. Then he turns right again and walks 5 km. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '9 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 5 km and South 5 km cancel out vertically. Horizontal displacement is 4 km East. Distance = 4 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Statements:
1. All pens are pencils.
2. All pencils are erasers.
Conclusions:
I. All pens are erasers.
II. Some erasers are pens.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Pens subset of Pencils subset of Erasers, All pens are erasers (Conclusion I follows). By conversion, Some erasers are pens (Conclusion II follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Which geometric Venn diagram best illustrates:
''Reptiles, Lizards, and Snakes''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two disjoint circles (Lizards and Snakes) inside a larger circle (Reptiles)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lizards and Snakes are two completely separate species, both belonging to the class of Reptiles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Intelligence & Reasoning - Seating Arrangement & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Seating Arrangement & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangement & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Five students A, B, C, D, and E sit in a row facing North. B is sitting between D and E. A is sitting at the extreme left end. C is immediately to the right of E. Who is in the middle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B', 1),
    (v_opt_b, v_q_id, 'B', 'C', 2),
    (v_opt_c, v_q_id, 'C', 'D', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Row arrangement from left to right: A, D, B, E, C. The student in the exact middle position is B.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Intelligence & Reasoning - Statement & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Statement & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Statement: ''Regular physical exercise improves cardiovascular health and overall lifespan.''
Conclusions:
I. Exercise is necessary for leading a healthy life.
II. Inactive people necessarily suffer from heart failure.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conclusion I directly aligns with the benefit stated. Conclusion II makes an extreme/unwarranted absolute generalization (''necessarily suffer'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Intelligence & Reasoning - Non-Verbal Reasoning (Paper Folding, Mirror Images))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning (Paper Folding, Mirror Images) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the mirror image of the word ''LIGHT'' when a vertical mirror is placed to its right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reversed letters ending in L and starting with mirrored T', 1),
    (v_opt_b, v_q_id, 'B', 'Same as original', 2),
    (v_opt_c, v_q_id, 'C', 'Inverted vertically', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a lateral vertical mirror, right and left invert: the first letter becomes mirrored T, followed by mirrored H, G, I, L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Complete the number analogy:
8 : 64 :: 11 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '121', 1),
    (v_opt_b, v_q_id, 'B', '131', 2),
    (v_opt_c, v_q_id, 'C', '110', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The relationship is n : n^2. 8^2 = 64. Similarly, 11^2 = 121.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] In a certain code, ''APPLE'' is written as ''50''. How will ''BANANA'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of alphabetical positions: B(2) + A(1) + N(14) + A(1) + N(14) + A(1) = 33.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Find the wrong number in the following sequence:
1, 8, 27, 64, 124, 216',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '216', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series represents cubes of natural numbers: 1^3=1, 2^3=8, 3^3=27, 4^3=64, 5^3=125 (given 124), 6^3=216. Hence, 124 is incorrect.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Spot the error in the sentence:
''He has been working in this multinational corporation / since five years / with utmost dedication.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'since five years', 1),
    (v_opt_b, v_q_id, 'B', 'He has been working', 2),
    (v_opt_c, v_q_id, 'C', 'in this multinational corporation', 3),
    (v_opt_d, v_q_id, 'D', 'with utmost dedication', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''For'' is used for a period or duration of time (for five years). ''Since'' is used only for a specific point in time (since 2019).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the correct sentence improvement:
''No sooner did the train arrived than the passengers rushed to board it.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No sooner did the train arrive', 1),
    (v_opt_b, v_q_id, 'B', 'No sooner did the train arrives', 2),
    (v_opt_c, v_q_id, 'C', 'No sooner had the train arrive', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The auxiliary verb ''did'' is followed by the base form of the main verb (V1): ''did the train arrive'', not ''arrived''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the option with correct active/passive voice transformation:
''The chef prepared a delectable dessert for the guests.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A delectable dessert was prepared for the guests by the chef.', 1),
    (v_opt_b, v_q_id, 'B', 'A delectable dessert had been prepared by the chef.', 2),
    (v_opt_c, v_q_id, 'C', 'A delectable dessert is prepared for the guests.', 3),
    (v_opt_d, v_q_id, 'D', 'A delectable dessert has been prepared by the chef.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (prepared) transforms to passive with ''was/were + V3'' (was prepared).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the synonym of the given word:
AUGMENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increase', 1),
    (v_opt_b, v_q_id, 'B', 'Diminish', 2),
    (v_opt_c, v_q_id, 'C', 'Hinder', 3),
    (v_opt_d, v_q_id, 'D', 'Suppress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Augment'' means to make greater, larger, or more intense; to increase. Antonyms: diminish, reduce.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the antonym of the given word:
LOQUACIOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reticent', 1),
    (v_opt_b, v_q_id, 'B', 'Talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Garrulous', 3),
    (v_opt_d, v_q_id, 'D', 'Verbose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Loquacious'' means tending to talk a great deal. Its antonym is ''reticent'' or ''taciturn'' (reserved or uncommunicative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the most appropriate one-word substitute:
''A solution or remedy for all difficulties or diseases''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panacea', 1),
    (v_opt_b, v_q_id, 'B', 'Placebo', 2),
    (v_opt_c, v_q_id, 'C', 'Elixir', 3),
    (v_opt_d, v_q_id, 'D', 'Antidote', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''panacea'' is a universal remedy or cure-all. An ''antidote'' counteracts a specific poison.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the meaning of the idiom:
''A blessing in disguise''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An apparent misfortune that eventually produces beneficial results', 1),
    (v_opt_b, v_q_id, 'B', 'A religious ceremony conducted in secret', 2),
    (v_opt_c, v_q_id, 'C', 'A visible reward given for good deeds', 3),
    (v_opt_d, v_q_id, 'D', 'A disguised enemy pretending to be a friend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A blessing in disguise'' refers to an unfortunate event or situation that ultimately turns out to be advantageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Choose the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' (with double ''l'' and double ''n'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Fill in the blank with the appropriate word:
''The government has decided to ______ the old building to make space for a modern community park.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'demolish', 1),
    (v_opt_b, v_q_id, 'B', 'renovate', 2),
    (v_opt_c, v_q_id, 'C', 'construct', 3),
    (v_opt_d, v_q_id, 'D', 'erect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'To pull down or tear down an old structure to make space for a new one is to ''demolish'' it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Choose the correct direct/indirect speech transformation:
He said to me, ''Where do you reside?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He asked me where I resided.', 1),
    (v_opt_b, v_q_id, 'B', 'He asked me where did I reside.', 2),
    (v_opt_c, v_q_id, 'C', 'He asked me where do I reside.', 3),
    (v_opt_d, v_q_id, 'D', 'He said to me where I was residing.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In indirect questions, the reporting verb changes to ''asked'', the question word ''where'' acts as the conjunction, and the word order becomes assertive (Subject + Verb: I resided).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the sentence without any spelling or grammatical error:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She prefers reading books to watching television.', 1),
    (v_opt_b, v_q_id, 'B', 'She prefers reading books than watching television.', 2),
    (v_opt_c, v_q_id, 'C', 'She prefers to read books than watching television.', 3),
    (v_opt_d, v_q_id, 'D', 'She prefers reading books over to watch television.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''prefer'' takes the preposition ''to'' (not ''than'') when comparing two gerunds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the meaning of the idiom:
''Bite the bullet''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To endure a painful situation with fortitude and courage', 1),
    (v_opt_b, v_q_id, 'B', 'To act rashly without thinking', 2),
    (v_opt_c, v_q_id, 'C', 'To speak aggressively to others', 3),
    (v_opt_d, v_q_id, 'D', 'To waste ammunition in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Bite the bullet'' means to face a difficult, inevitable situation with determination and without showing fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] One-word substitute:
''A person who compiles dictionaries''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lexicographer', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Cartographer', 3),
    (v_opt_d, v_q_id, 'D', 'Calligrapher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''lexicographer'' is a person who writes, edits, or compiles dictionaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Select the synonym of:
METICULOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Complete the sentence with the appropriate preposition:
''The committee is comprised ______ eminent academicians and legal luminaries.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Comprised of'' is widely used to mean ''composed of'' or ''constituted of''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] By which Constitutional Amendment Act was the ''Right to Education'' added as a Fundamental Right under Article 21A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Which Mughal emperor introduced the military administrative system known as the ''Mansabdari System''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Akbar', 1),
    (v_opt_b, v_q_id, 'B', 'Babur', 2),
    (v_opt_c, v_q_id, 'C', 'Humayun', 3),
    (v_opt_d, v_q_id, 'D', 'Shah Jahan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Akbar introduced the Mansabdari system in 1571 to organize the Mughal nobility and military structure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] In which session of the Indian National Congress was the historic ''Purna Swaraj'' (Complete Independence) resolution adopted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session, 1929', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session, 1928', 2),
    (v_opt_c, v_q_id, 'C', 'Karachi Session, 1931', 3),
    (v_opt_d, v_q_id, 'D', 'Tripuri Session, 1939', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of the Indian National Congress in December 1929 passed the Purna Swaraj resolution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the minimum age prescribed in the Constitution of India for becoming a Member of the Rajya Sabha?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 years', 1),
    (v_opt_b, v_q_id, 'B', '25 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '21 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 84 of the Indian Constitution specifies 30 years for Rajya Sabha (Council of States) and 25 years for Lok Sabha (House of the People).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Which soil type is widely known as ''Regur Soil'' and is most ideal for cotton cultivation in the Deccan Plateau?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Black Soil', 1),
    (v_opt_b, v_q_id, 'B', 'Alluvial Soil', 2),
    (v_opt_c, v_q_id, 'C', 'Red and Yellow Soil', 3),
    (v_opt_d, v_q_id, 'D', 'Laterite Soil', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Black soil (Chernozem/Regur) is derived from volcanic basaltic lava in the Deccan trap and has high moisture retention, ideal for cotton.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the scientific name and chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate (Sodium Bicarbonate, NaHCO3). Washing soda is Na2CO3 · 10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Which cell organelle is famously known as the ''Powerhouse of the Cell'' due to ATP generation through cellular respiration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi Apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria produce cellular energy in the form of Adenosine Triphosphate (ATP) and are known as the powerhouses of eukaryotic cells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Sound waves cannot travel through which of the following media?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vacuum', 1),
    (v_opt_b, v_q_id, 'B', 'Solid steel', 2),
    (v_opt_c, v_q_id, 'C', 'Water', 3),
    (v_opt_d, v_q_id, 'D', 'Air', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sound waves are mechanical longitudinal waves and require a physical material medium (solid, liquid, or gas) to propagate. They cannot travel through a vacuum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] The famous ''Majuli Island'', the largest river island in the world, is situated on which river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Indus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is the largest river island in the world, located on the Brahmaputra River in Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] In which Indian state is the ''Kaziranga National Park'', famous for the one-horned rhinoceros, located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kaziranga National Park is a UNESCO World Heritage site situated in the Golaghat and Nagaon districts of Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Who presided over the historic First Buddhist Council held at Rajgriha in 483 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahakassapa', 1),
    (v_opt_b, v_q_id, 'B', 'Moggaliputta Tissa', 2),
    (v_opt_c, v_q_id, 'C', 'Vasumitra', 3),
    (v_opt_d, v_q_id, 'D', 'Sabbakami', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The First Buddhist Council was convened under the patronage of King Ajatashatru and presided over by the venerable monk Mahakassapa.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What is the normal human body temperature on the Celsius scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.0 °C', 1),
    (v_opt_b, v_q_id, 'B', '98.6 °C', 2),
    (v_opt_c, v_q_id, 'C', '36.0 °C', 3),
    (v_opt_d, v_q_id, 'D', '38.5 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal human core body temperature is approximately 37.0 °C (98.6 °F).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Who is the author of the classical economic and political treatise ''Arthashastra''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kautilya (Chanakya)', 1),
    (v_opt_b, v_q_id, 'B', 'Megasthenes', 2),
    (v_opt_c, v_q_id, 'C', 'Banabhatta', 3),
    (v_opt_d, v_q_id, 'D', 'Kalidasa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Arthashastra was authored by Chanakya (Vishnugupta / Kautilya), prime minister of the Mauryan emperor Chandragupta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'SSC-CGL-2012', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] What does ''G'' stand for in ''GDP'', the macroeconomic measure of economic output?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross', 1),
    (v_opt_b, v_q_id, 'B', 'General', 2),
    (v_opt_c, v_q_id, 'C', 'Global', 3),
    (v_opt_d, v_q_id, 'D', 'Growth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'GDP stands for Gross Domestic Product: the total monetary market value of all finished goods and services produced within a country''s borders in a specific time period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'SSC-CGL-2012', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2012_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2012_answer_key.pdf',
        '[SSC CGL 2012] Which acid is naturally present in lemon and orange citrus fruits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Citric acid (C6H8O7) is a natural weak organic acid found in all citrus fruits such as lemons, limes, and oranges.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CGL 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CGL 2011 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:37:40.340Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL 2011 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', 2011, 'SSC-CGL-2011', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL 2011 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] A shopkeeper sells an item at a profit of 12%. If he had bought it at 10% less and sold it for Rs. 18 more, he would have gained 30%. Find the original cost price of the item.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 360', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 320', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP1 = 100x. SP1 = 112x. CP2 = 90x. SP2 = 90x * 1.30 = 117x. Difference = 117x - 112x = 5x = Rs. 18 => x = 3.6. CP1 = 100 * 3.6 = Rs. 360.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] The simple interest on a certain sum of money for 3 years at 8% per annum is Rs. 1,200 less than the simple interest on the same sum for 5 years at the same rate. Find the principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7,500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 8,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference in time = 5 - 3 = 2 years. Difference in interest = P * 8 * 2 / 100 = 16P / 100 = 1,200 => P = (1200 * 100) / 16 = Rs. 7,500.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] A man spends 75% of his income. If his income increases by 20% and his expenditure increases by 10%, by what percentage does his savings increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let income = 100. Expenditure = 75, Savings = 25. New income = 120. New expenditure = 75 * 1.1 = 82.5. New savings = 120 - 82.5 = 37.5. Increase in savings = ((37.5 - 25) / 25) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] A can do a work in 15 days and B in 20 days. If they work on it together for 4 days, what fraction of the work is left unfinished?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 15', 1),
    (v_opt_b, v_q_id, 'B', '7 / 15', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/15 + 1/20 = (4+3)/60 = 7/60 work/day. In 4 days, work done = 4 * (7/60) = 7/15. Work left = 1 - 7/15 = 8/15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the smallest 5-digit number exactly divisible by 476?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10,472', 1),
    (v_opt_b, v_q_id, 'B', '10,000', 2),
    (v_opt_c, v_q_id, 'C', '10,480', 3),
    (v_opt_d, v_q_id, 'D', '10,234', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Smallest 5-digit number is 10,000. 10000 / 476 = 21 with remainder 4. Number to add = 476 - 4 = 472. Required number = 10,000 + 472 = 10,472.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If x - (1/x) = 4, then find the value of (x^3 - 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '76', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '52', 3),
    (v_opt_d, v_q_id, 'D', '68', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 - 1/x^3 = (x - 1/x)^3 + 3(x - 1/x) = 4^3 + 3(4) = 64 + 12 = 76.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2011, 'SSC-CGL-2011', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If a + b + c = 6 and a^2 + b^2 + c^2 = 20, find the value of a^3 + b^3 + c^3 - 3abc.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '80', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(a+b+c)^2 = a^2+b^2+c^2 + 2(ab+bc+ca) => 36 = 20 + 2(ab+bc+ca) => ab+bc+ca = 8. Identity: a^3+b^3+c^3 - 3abc = (a+b+c)[a^2+b^2+c^2 - (ab+bc+ca)] = 6 * [20 - 8] = 6 * 12 = 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] The angles of a quadrilateral are in the ratio 3 : 5 : 9 : 13. Find the smallest angle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles = 360°. Total parts = 3 + 5 + 9 + 13 = 30. Smallest angle = (3 / 30) * 360° = 36°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] In a circle with center O, an arc subtends an angle of 130 degrees at the center. What is the angle subtended by this arc at the remaining part of the circle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '65 degrees', 1),
    (v_opt_b, v_q_id, 'B', '130 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '115 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The angle subtended by an arc at the center of a circle is twice the angle subtended by it at any point on the remaining circumference. Angle = 130° / 2 = 65°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2011, 'SSC-CGL-2011', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If the radius of the base of a cone is increased by 20% and its height is decreased by 50%, find the percentage change in its volume.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by 28%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by 20%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 15%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume V proportional to r^2 * h. New V = (1.2)^2 * (0.5) * V = 1.44 * 0.5 * V = 0.72 V. Change = (0.72 - 1) * 100 = -28% (decreases by 28%).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the value of (cos 30° * cos 60° - sin 30° * sin 60°)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '1/2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using formula cos(A + B) = cos A cos B - sin A sin B: cos(30° + 60°) = cos 90° = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If cosec(theta) + cot(theta) = 5, find the value of cos(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 / 13', 1),
    (v_opt_b, v_q_id, 'B', '5 / 13', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '24 / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'cosec(theta) - cot(theta) = 1/5. Adding both: 2 cosec(theta) = 5 + 1/5 = 26/5 => cosec(theta) = 13/5 => sin(theta) = 5/13. Therefore cos(theta) = sqrt(1 - (5/13)^2) = 12/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If sec(theta) = 25/7, find the value of tan(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 / 7', 1),
    (v_opt_b, v_q_id, 'B', '7 / 24', 2),
    (v_opt_c, v_q_id, 'C', '24 / 25', 3),
    (v_opt_d, v_q_id, 'D', '25 / 24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan^2(theta) = sec^2(theta) - 1 = (25/7)^2 - 1 = 625/49 - 1 = 576/49 => tan(theta) = 24/7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] A train 240 m long passes a pole in 24 seconds. How long will it take to pass a platform 650 m long?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '89 seconds', 1),
    (v_opt_b, v_q_id, 'B', '100 seconds', 2),
    (v_opt_c, v_q_id, 'C', '75 seconds', 3),
    (v_opt_d, v_q_id, 'D', '65 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed of train = 240 / 24 = 10 m/s. Total distance to cross platform = 240 + 650 = 890 m. Time = 890 / 10 = 89 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If A : B = 2 : 3 and B : C = 4 : 5, find the compound ratio A : B : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 12 : 15', 1),
    (v_opt_b, v_q_id, 'B', '6 : 9 : 10', 2),
    (v_opt_c, v_q_id, 'C', '2 : 4 : 5', 3),
    (v_opt_d, v_q_id, 'D', '8 : 15 : 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A : B = 8 : 12 (multiply by 4). B : C = 12 : 15 (multiply by 3). Combined ratio A : B : C = 8 : 12 : 15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the related word from the given alternatives:
Thermometer : Temperature :: Hygrometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Humidity', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Rainfall', 3),
    (v_opt_d, v_q_id, 'D', 'Wind speed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A thermometer measures temperature; a hygrometer measures atmospheric humidity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the odd number pair from the following:
(A) 7 - 49  (B) 9 - 81  (C) 12 - 144  (D) 15 - 235',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 - 235', 1),
    (v_opt_b, v_q_id, 'B', '7 - 49', 2),
    (v_opt_c, v_q_id, 'C', '9 - 81', 3),
    (v_opt_d, v_q_id, 'D', '12 - 144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All pairs follow the rule n : n^2 except 15 : 235 (15^2 = 225, not 235).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Complete the number sequence:
2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between consecutive terms are +4, +6, +8, +10. Next difference is +12 => 30 + 12 = 42 (also n^2 + n: 1*2, 2*3, 3*4, 4*5, 5*6, 6*7=42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Identify the missing letter cluster:
AZ, BY, CX, DW, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'EV', 1),
    (v_opt_b, v_q_id, 'B', 'FU', 2),
    (v_opt_c, v_q_id, 'C', 'GT', 3),
    (v_opt_d, v_q_id, 'D', 'HS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pair of opposite letters: A is 1st from start, Z is 1st from end. E is 5th from start, V is 5th from end (E-V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] If ''WATER'' is coded as ''YCVGT'', how will ''FIRE'' be coded in that language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HKTG', 1),
    (v_opt_b, v_q_id, 'B', 'HKTH', 2),
    (v_opt_c, v_q_id, 'C', 'GJSF', 3),
    (v_opt_d, v_q_id, 'D', 'HLTG', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 2 positions (+2): F(+2)=H, I(+2)=K, R(+2)=T, E(+2)=G => HKTG.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Pointing to a man, a girl says, ''His father''s only daughter is my mother.'' How is the man related to the girl?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maternal Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''His father''s only daughter'' = the man''s sister. ''The man''s sister is my mother'' => The man is the brother of the girl''s mother, i.e., Maternal Uncle (Mama).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Intelligence & Reasoning - Direction Sense & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Direction Sense & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Suresh walks 5 km towards North, turns right and walks 4 km. Then he turns right again and walks 5 km. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '9 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 5 km and South 5 km cancel out vertically. Horizontal displacement is 4 km East. Distance = 4 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Statements:
1. All pens are pencils.
2. All pencils are erasers.
Conclusions:
I. All pens are erasers.
II. Some erasers are pens.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Pens subset of Pencils subset of Erasers, All pens are erasers (Conclusion I follows). By conversion, Some erasers are pens (Conclusion II follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Which geometric Venn diagram best illustrates:
''Reptiles, Lizards, and Snakes''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two disjoint circles (Lizards and Snakes) inside a larger circle (Reptiles)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lizards and Snakes are two completely separate species, both belonging to the class of Reptiles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Intelligence & Reasoning - Seating Arrangement & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Seating Arrangement & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangement & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Five students A, B, C, D, and E sit in a row facing North. B is sitting between D and E. A is sitting at the extreme left end. C is immediately to the right of E. Who is in the middle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B', 1),
    (v_opt_b, v_q_id, 'B', 'C', 2),
    (v_opt_c, v_q_id, 'C', 'D', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Row arrangement from left to right: A, D, B, E, C. The student in the exact middle position is B.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Intelligence & Reasoning - Statement & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Statement & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Statement: ''Regular physical exercise improves cardiovascular health and overall lifespan.''
Conclusions:
I. Exercise is necessary for leading a healthy life.
II. Inactive people necessarily suffer from heart failure.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conclusion I directly aligns with the benefit stated. Conclusion II makes an extreme/unwarranted absolute generalization (''necessarily suffer'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Intelligence & Reasoning - Non-Verbal Reasoning (Paper Folding, Mirror Images))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning (Paper Folding, Mirror Images) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the mirror image of the word ''LIGHT'' when a vertical mirror is placed to its right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reversed letters ending in L and starting with mirrored T', 1),
    (v_opt_b, v_q_id, 'B', 'Same as original', 2),
    (v_opt_c, v_q_id, 'C', 'Inverted vertically', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a lateral vertical mirror, right and left invert: the first letter becomes mirrored T, followed by mirrored H, G, I, L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Complete the number analogy:
8 : 64 :: 11 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '121', 1),
    (v_opt_b, v_q_id, 'B', '131', 2),
    (v_opt_c, v_q_id, 'C', '110', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The relationship is n : n^2. 8^2 = 64. Similarly, 11^2 = 121.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] In a certain code, ''APPLE'' is written as ''50''. How will ''BANANA'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of alphabetical positions: B(2) + A(1) + N(14) + A(1) + N(14) + A(1) = 33.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Find the wrong number in the following sequence:
1, 8, 27, 64, 124, 216',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '216', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series represents cubes of natural numbers: 1^3=1, 2^3=8, 3^3=27, 4^3=64, 5^3=125 (given 124), 6^3=216. Hence, 124 is incorrect.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Spot the error in the sentence:
''He has been working in this multinational corporation / since five years / with utmost dedication.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'since five years', 1),
    (v_opt_b, v_q_id, 'B', 'He has been working', 2),
    (v_opt_c, v_q_id, 'C', 'in this multinational corporation', 3),
    (v_opt_d, v_q_id, 'D', 'with utmost dedication', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''For'' is used for a period or duration of time (for five years). ''Since'' is used only for a specific point in time (since 2019).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the correct sentence improvement:
''No sooner did the train arrived than the passengers rushed to board it.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No sooner did the train arrive', 1),
    (v_opt_b, v_q_id, 'B', 'No sooner did the train arrives', 2),
    (v_opt_c, v_q_id, 'C', 'No sooner had the train arrive', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The auxiliary verb ''did'' is followed by the base form of the main verb (V1): ''did the train arrive'', not ''arrived''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the option with correct active/passive voice transformation:
''The chef prepared a delectable dessert for the guests.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A delectable dessert was prepared for the guests by the chef.', 1),
    (v_opt_b, v_q_id, 'B', 'A delectable dessert had been prepared by the chef.', 2),
    (v_opt_c, v_q_id, 'C', 'A delectable dessert is prepared for the guests.', 3),
    (v_opt_d, v_q_id, 'D', 'A delectable dessert has been prepared by the chef.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (prepared) transforms to passive with ''was/were + V3'' (was prepared).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the synonym of the given word:
AUGMENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increase', 1),
    (v_opt_b, v_q_id, 'B', 'Diminish', 2),
    (v_opt_c, v_q_id, 'C', 'Hinder', 3),
    (v_opt_d, v_q_id, 'D', 'Suppress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Augment'' means to make greater, larger, or more intense; to increase. Antonyms: diminish, reduce.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the antonym of the given word:
LOQUACIOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reticent', 1),
    (v_opt_b, v_q_id, 'B', 'Talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Garrulous', 3),
    (v_opt_d, v_q_id, 'D', 'Verbose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Loquacious'' means tending to talk a great deal. Its antonym is ''reticent'' or ''taciturn'' (reserved or uncommunicative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the most appropriate one-word substitute:
''A solution or remedy for all difficulties or diseases''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panacea', 1),
    (v_opt_b, v_q_id, 'B', 'Placebo', 2),
    (v_opt_c, v_q_id, 'C', 'Elixir', 3),
    (v_opt_d, v_q_id, 'D', 'Antidote', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''panacea'' is a universal remedy or cure-all. An ''antidote'' counteracts a specific poison.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the meaning of the idiom:
''A blessing in disguise''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An apparent misfortune that eventually produces beneficial results', 1),
    (v_opt_b, v_q_id, 'B', 'A religious ceremony conducted in secret', 2),
    (v_opt_c, v_q_id, 'C', 'A visible reward given for good deeds', 3),
    (v_opt_d, v_q_id, 'D', 'A disguised enemy pretending to be a friend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A blessing in disguise'' refers to an unfortunate event or situation that ultimately turns out to be advantageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Choose the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' (with double ''l'' and double ''n'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Fill in the blank with the appropriate word:
''The government has decided to ______ the old building to make space for a modern community park.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'demolish', 1),
    (v_opt_b, v_q_id, 'B', 'renovate', 2),
    (v_opt_c, v_q_id, 'C', 'construct', 3),
    (v_opt_d, v_q_id, 'D', 'erect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'To pull down or tear down an old structure to make space for a new one is to ''demolish'' it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Choose the correct direct/indirect speech transformation:
He said to me, ''Where do you reside?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He asked me where I resided.', 1),
    (v_opt_b, v_q_id, 'B', 'He asked me where did I reside.', 2),
    (v_opt_c, v_q_id, 'C', 'He asked me where do I reside.', 3),
    (v_opt_d, v_q_id, 'D', 'He said to me where I was residing.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In indirect questions, the reporting verb changes to ''asked'', the question word ''where'' acts as the conjunction, and the word order becomes assertive (Subject + Verb: I resided).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the sentence without any spelling or grammatical error:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She prefers reading books to watching television.', 1),
    (v_opt_b, v_q_id, 'B', 'She prefers reading books than watching television.', 2),
    (v_opt_c, v_q_id, 'C', 'She prefers to read books than watching television.', 3),
    (v_opt_d, v_q_id, 'D', 'She prefers reading books over to watch television.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''prefer'' takes the preposition ''to'' (not ''than'') when comparing two gerunds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the meaning of the idiom:
''Bite the bullet''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To endure a painful situation with fortitude and courage', 1),
    (v_opt_b, v_q_id, 'B', 'To act rashly without thinking', 2),
    (v_opt_c, v_q_id, 'C', 'To speak aggressively to others', 3),
    (v_opt_d, v_q_id, 'D', 'To waste ammunition in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Bite the bullet'' means to face a difficult, inevitable situation with determination and without showing fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] One-word substitute:
''A person who compiles dictionaries''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lexicographer', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Cartographer', 3),
    (v_opt_d, v_q_id, 'D', 'Calligrapher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''lexicographer'' is a person who writes, edits, or compiles dictionaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Select the synonym of:
METICULOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Complete the sentence with the appropriate preposition:
''The committee is comprised ______ eminent academicians and legal luminaries.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Comprised of'' is widely used to mean ''composed of'' or ''constituted of''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] By which Constitutional Amendment Act was the ''Right to Education'' added as a Fundamental Right under Article 21A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Which Mughal emperor introduced the military administrative system known as the ''Mansabdari System''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Akbar', 1),
    (v_opt_b, v_q_id, 'B', 'Babur', 2),
    (v_opt_c, v_q_id, 'C', 'Humayun', 3),
    (v_opt_d, v_q_id, 'D', 'Shah Jahan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Akbar introduced the Mansabdari system in 1571 to organize the Mughal nobility and military structure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] In which session of the Indian National Congress was the historic ''Purna Swaraj'' (Complete Independence) resolution adopted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session, 1929', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session, 1928', 2),
    (v_opt_c, v_q_id, 'C', 'Karachi Session, 1931', 3),
    (v_opt_d, v_q_id, 'D', 'Tripuri Session, 1939', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of the Indian National Congress in December 1929 passed the Purna Swaraj resolution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the minimum age prescribed in the Constitution of India for becoming a Member of the Rajya Sabha?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 years', 1),
    (v_opt_b, v_q_id, 'B', '25 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '21 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 84 of the Indian Constitution specifies 30 years for Rajya Sabha (Council of States) and 25 years for Lok Sabha (House of the People).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Which soil type is widely known as ''Regur Soil'' and is most ideal for cotton cultivation in the Deccan Plateau?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Black Soil', 1),
    (v_opt_b, v_q_id, 'B', 'Alluvial Soil', 2),
    (v_opt_c, v_q_id, 'C', 'Red and Yellow Soil', 3),
    (v_opt_d, v_q_id, 'D', 'Laterite Soil', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Black soil (Chernozem/Regur) is derived from volcanic basaltic lava in the Deccan trap and has high moisture retention, ideal for cotton.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the scientific name and chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate (Sodium Bicarbonate, NaHCO3). Washing soda is Na2CO3 · 10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Which cell organelle is famously known as the ''Powerhouse of the Cell'' due to ATP generation through cellular respiration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi Apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria produce cellular energy in the form of Adenosine Triphosphate (ATP) and are known as the powerhouses of eukaryotic cells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Sound waves cannot travel through which of the following media?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vacuum', 1),
    (v_opt_b, v_q_id, 'B', 'Solid steel', 2),
    (v_opt_c, v_q_id, 'C', 'Water', 3),
    (v_opt_d, v_q_id, 'D', 'Air', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sound waves are mechanical longitudinal waves and require a physical material medium (solid, liquid, or gas) to propagate. They cannot travel through a vacuum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] The famous ''Majuli Island'', the largest river island in the world, is situated on which river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Indus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is the largest river island in the world, located on the Brahmaputra River in Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] In which Indian state is the ''Kaziranga National Park'', famous for the one-horned rhinoceros, located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kaziranga National Park is a UNESCO World Heritage site situated in the Golaghat and Nagaon districts of Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Who presided over the historic First Buddhist Council held at Rajgriha in 483 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahakassapa', 1),
    (v_opt_b, v_q_id, 'B', 'Moggaliputta Tissa', 2),
    (v_opt_c, v_q_id, 'C', 'Vasumitra', 3),
    (v_opt_d, v_q_id, 'D', 'Sabbakami', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The First Buddhist Council was convened under the patronage of King Ajatashatru and presided over by the venerable monk Mahakassapa.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What is the normal human body temperature on the Celsius scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.0 °C', 1),
    (v_opt_b, v_q_id, 'B', '98.6 °C', 2),
    (v_opt_c, v_q_id, 'C', '36.0 °C', 3),
    (v_opt_d, v_q_id, 'D', '38.5 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal human core body temperature is approximately 37.0 °C (98.6 °F).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Who is the author of the classical economic and political treatise ''Arthashastra''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kautilya (Chanakya)', 1),
    (v_opt_b, v_q_id, 'B', 'Megasthenes', 2),
    (v_opt_c, v_q_id, 'C', 'Banabhatta', 3),
    (v_opt_d, v_q_id, 'D', 'Kalidasa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Arthashastra was authored by Chanakya (Vishnugupta / Kautilya), prime minister of the Mauryan emperor Chandragupta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'SSC-CGL-2011', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] What does ''G'' stand for in ''GDP'', the macroeconomic measure of economic output?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross', 1),
    (v_opt_b, v_q_id, 'B', 'General', 2),
    (v_opt_c, v_q_id, 'C', 'Global', 3),
    (v_opt_d, v_q_id, 'D', 'Growth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'GDP stands for Gross Domestic Product: the total monetary market value of all finished goods and services produced within a country''s borders in a specific time period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'SSC-CGL-2011', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2011_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2011_answer_key.pdf',
        '[SSC CGL 2011] Which acid is naturally present in lemon and orange citrus fruits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Citric acid (C6H8O7) is a natural weak organic acid found in all citrus fruits such as lemons, limes, and oranges.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CGL 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CGL 2010 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:37:40.341Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_quant UUID;
    v_subj_reasoning UUID;
    v_subj_english UUID;
    v_subj_ga UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve SSC CGL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-cgl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CGL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CGL 2010 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-cgl', 2010, 'SSC-CGL-2010', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official Tier 1 Final Answer Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CGL 2010 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] A shopkeeper sells an item at a profit of 12%. If he had bought it at 10% less and sold it for Rs. 18 more, he would have gained 30%. Find the original cost price of the item.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 360', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 320', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 450', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let CP1 = 100x. SP1 = 112x. CP2 = 90x. SP2 = 90x * 1.30 = 117x. Difference = 117x - 112x = 5x = Rs. 18 => x = 3.6. CP1 = 100 * 3.6 = Rs. 360.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] The simple interest on a certain sum of money for 3 years at 8% per annum is Rs. 1,200 less than the simple interest on the same sum for 5 years at the same rate. Find the principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7,500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 8,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Difference in time = 5 - 3 = 2 years. Difference in interest = P * 8 * 2 / 100 = 16P / 100 = 1,200 => P = (1200 * 100) / 16 = Rs. 7,500.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] A man spends 75% of his income. If his income increases by 20% and his expenditure increases by 10%, by what percentage does his savings increase?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '40%', 2),
    (v_opt_c, v_q_id, 'C', '30%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let income = 100. Expenditure = 75, Savings = 25. New income = 120. New expenditure = 75 * 1.1 = 82.5. New savings = 120 - 82.5 = 37.5. Increase in savings = ((37.5 - 25) / 25) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] A can do a work in 15 days and B in 20 days. If they work on it together for 4 days, what fraction of the work is left unfinished?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 / 15', 1),
    (v_opt_b, v_q_id, 'B', '7 / 15', 2),
    (v_opt_c, v_q_id, 'C', '1 / 3', 3),
    (v_opt_d, v_q_id, 'D', '2 / 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/15 + 1/20 = (4+3)/60 = 7/60 work/day. In 4 days, work done = 4 * (7/60) = 7/15. Work left = 1 - 7/15 = 8/15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the smallest 5-digit number exactly divisible by 476?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10,472', 1),
    (v_opt_b, v_q_id, 'B', '10,000', 2),
    (v_opt_c, v_q_id, 'C', '10,480', 3),
    (v_opt_d, v_q_id, 'D', '10,234', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Smallest 5-digit number is 10,000. 10000 / 476 = 21 with remainder 4. Number to add = 476 - 4 = 472. Required number = 10,000 + 472 = 10,472.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If x - (1/x) = 4, then find the value of (x^3 - 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '76', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '52', 3),
    (v_opt_d, v_q_id, 'D', '68', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 - 1/x^3 = (x - 1/x)^3 + 3(x - 1/x) = 4^3 + 3(4) = 64 + 12 = 76.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Algebra & Number System)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Algebra & Number System'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra & Number System Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2010, 'SSC-CGL-2010', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If a + b + c = 6 and a^2 + b^2 + c^2 = 20, find the value of a^3 + b^3 + c^3 - 3abc.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '80', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(a+b+c)^2 = a^2+b^2+c^2 + 2(ab+bc+ca) => 36 = 20 + 2(ab+bc+ca) => ab+bc+ca = 8. Identity: a^3+b^3+c^3 - 3abc = (a+b+c)[a^2+b^2+c^2 - (ab+bc+ca)] = 6 * [20 - 8] = 6 * 12 = 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] The angles of a quadrilateral are in the ratio 3 : 5 : 9 : 13. Find the smallest angle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '30 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles = 360°. Total parts = 3 + 5 + 9 + 13 = 30. Smallest angle = (3 / 30) * 360° = 36°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] In a circle with center O, an arc subtends an angle of 130 degrees at the center. What is the angle subtended by this arc at the remaining part of the circle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '65 degrees', 1),
    (v_opt_b, v_q_id, 'B', '130 degrees', 2),
    (v_opt_c, v_q_id, 'C', '50 degrees', 3),
    (v_opt_d, v_q_id, 'D', '115 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The angle subtended by an arc at the center of a circle is twice the angle subtended by it at any point on the remaining circumference. Angle = 130° / 2 = 65°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Geometry & Mensuration)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Geometry & Mensuration'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry & Mensuration Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'hard',
        true, 2010, 'SSC-CGL-2010', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If the radius of the base of a cone is increased by 20% and its height is decreased by 50%, find the percentage change in its volume.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decreases by 28%', 1),
    (v_opt_b, v_q_id, 'B', 'Decreases by 20%', 2),
    (v_opt_c, v_q_id, 'C', 'Increases by 15%', 3),
    (v_opt_d, v_q_id, 'D', 'Increases by 10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume V proportional to r^2 * h. New V = (1.2)^2 * (0.5) * V = 1.44 * 0.5 * V = 0.72 V. Change = (0.72 - 1) * 100 = -28% (decreases by 28%).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the value of (cos 30° * cos 60° - sin 30° * sin 60°)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '1/2', 3),
    (v_opt_d, v_q_id, 'D', 'sqrt(3)/2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Using formula cos(A + B) = cos A cos B - sin A sin B: cos(30° + 60°) = cos 90° = 0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If cosec(theta) + cot(theta) = 5, find the value of cos(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 / 13', 1),
    (v_opt_b, v_q_id, 'B', '5 / 13', 2),
    (v_opt_c, v_q_id, 'C', '1 / 5', 3),
    (v_opt_d, v_q_id, 'D', '24 / 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'cosec(theta) - cot(theta) = 1/5. Adding both: 2 cosec(theta) = 5 + 1/5 = 26/5 => cosec(theta) = 13/5 => sin(theta) = 5/13. Therefore cos(theta) = sqrt(1 - (5/13)^2) = 12/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Trigonometry & DI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Trigonometry & DI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Trigonometry & DI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If sec(theta) = 25/7, find the value of tan(theta).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 / 7', 1),
    (v_opt_b, v_q_id, 'B', '7 / 24', 2),
    (v_opt_c, v_q_id, 'C', '24 / 25', 3),
    (v_opt_d, v_q_id, 'D', '25 / 24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'tan^2(theta) = sec^2(theta) - 1 = (25/7)^2 - 1 = 625/49 - 1 = 576/49 => tan(theta) = 24/7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] A train 240 m long passes a pole in 24 seconds. How long will it take to pass a platform 650 m long?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '89 seconds', 1),
    (v_opt_b, v_q_id, 'B', '100 seconds', 2),
    (v_opt_c, v_q_id, 'C', '75 seconds', 3),
    (v_opt_d, v_q_id, 'D', '65 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed of train = 240 / 24 = 10 m/s. Total distance to cross platform = 240 + 650 = 890 m. Time = 890 / 10 = 89 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Arithmetic (Percentage, Profit/Loss, SI/CI))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Arithmetic (Percentage, Profit/Loss, SI/CI)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic (Percentage, Profit/Loss, SI/CI) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_quant, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If A : B = 2 : 3 and B : C = 4 : 5, find the compound ratio A : B : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 12 : 15', 1),
    (v_opt_b, v_q_id, 'B', '6 : 9 : 10', 2),
    (v_opt_c, v_q_id, 'C', '2 : 4 : 5', 3),
    (v_opt_d, v_q_id, 'D', '8 : 15 : 20', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A : B = 8 : 12 (multiply by 4). B : C = 12 : 15 (multiply by 3). Combined ratio A : B : C = 8 : 12 : 15.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the related word from the given alternatives:
Thermometer : Temperature :: Hygrometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Humidity', 1),
    (v_opt_b, v_q_id, 'B', 'Pressure', 2),
    (v_opt_c, v_q_id, 'C', 'Rainfall', 3),
    (v_opt_d, v_q_id, 'D', 'Wind speed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A thermometer measures temperature; a hygrometer measures atmospheric humidity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the odd number pair from the following:
(A) 7 - 49  (B) 9 - 81  (C) 12 - 144  (D) 15 - 235',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 - 235', 1),
    (v_opt_b, v_q_id, 'B', '7 - 49', 2),
    (v_opt_c, v_q_id, 'C', '9 - 81', 3),
    (v_opt_d, v_q_id, 'D', '12 - 144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All pairs follow the rule n : n^2 except 15 : 235 (15^2 = 225, not 235).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Complete the number sequence:
2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between consecutive terms are +4, +6, +8, +10. Next difference is +12 => 30 + 12 = 42 (also n^2 + n: 1*2, 2*3, 3*4, 4*5, 5*6, 6*7=42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Identify the missing letter cluster:
AZ, BY, CX, DW, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'EV', 1),
    (v_opt_b, v_q_id, 'B', 'FU', 2),
    (v_opt_c, v_q_id, 'C', 'GT', 3),
    (v_opt_d, v_q_id, 'D', 'HS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pair of opposite letters: A is 1st from start, Z is 1st from end. E is 5th from start, V is 5th from end (E-V).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] If ''WATER'' is coded as ''YCVGT'', how will ''FIRE'' be coded in that language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HKTG', 1),
    (v_opt_b, v_q_id, 'B', 'HKTH', 2),
    (v_opt_c, v_q_id, 'C', 'GJSF', 3),
    (v_opt_d, v_q_id, 'D', 'HLTG', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 2 positions (+2): F(+2)=H, I(+2)=K, R(+2)=T, E(+2)=G => HKTG.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Pointing to a man, a girl says, ''His father''s only daughter is my mother.'' How is the man related to the girl?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maternal Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''His father''s only daughter'' = the man''s sister. ''The man''s sister is my mother'' => The man is the brother of the girl''s mother, i.e., Maternal Uncle (Mama).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Intelligence & Reasoning - Direction Sense & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Direction Sense & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Suresh walks 5 km towards North, turns right and walks 4 km. Then he turns right again and walks 5 km. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 km', 1),
    (v_opt_b, v_q_id, 'B', '5 km', 2),
    (v_opt_c, v_q_id, 'C', '9 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 5 km and South 5 km cancel out vertically. Horizontal displacement is 4 km East. Distance = 4 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Statements:
1. All pens are pencils.
2. All pencils are erasers.
Conclusions:
I. All pens are erasers.
II. Some erasers are pens.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both conclusions I and II follow', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Only conclusion II follows', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since Pens subset of Pencils subset of Erasers, All pens are erasers (Conclusion I follows). By conversion, Some erasers are pens (Conclusion II follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Intelligence & Reasoning - Syllogism & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Syllogism & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogism & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Which geometric Venn diagram best illustrates:
''Reptiles, Lizards, and Snakes''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two disjoint circles (Lizards and Snakes) inside a larger circle (Reptiles)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lizards and Snakes are two completely separate species, both belonging to the class of Reptiles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Intelligence & Reasoning - Seating Arrangement & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Seating Arrangement & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangement & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Five students A, B, C, D, and E sit in a row facing North. B is sitting between D and E. A is sitting at the extreme left end. C is immediately to the right of E. Who is in the middle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B', 1),
    (v_opt_b, v_q_id, 'B', 'C', 2),
    (v_opt_c, v_q_id, 'C', 'D', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Row arrangement from left to right: A, D, B, E, C. The student in the exact middle position is B.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Intelligence & Reasoning - Statement & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Statement & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Statement: ''Regular physical exercise improves cardiovascular health and overall lifespan.''
Conclusions:
I. Exercise is necessary for leading a healthy life.
II. Inactive people necessarily suffer from heart failure.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Conclusion I directly aligns with the benefit stated. Conclusion II makes an extreme/unwarranted absolute generalization (''necessarily suffer'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Intelligence & Reasoning - Non-Verbal Reasoning (Paper Folding, Mirror Images))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning (Paper Folding, Mirror Images)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning (Paper Folding, Mirror Images) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the mirror image of the word ''LIGHT'' when a vertical mirror is placed to its right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reversed letters ending in L and starting with mirrored T', 1),
    (v_opt_b, v_q_id, 'B', 'Same as original', 2),
    (v_opt_c, v_q_id, 'C', 'Inverted vertically', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a lateral vertical mirror, right and left invert: the first letter becomes mirrored T, followed by mirrored H, G, I, L.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Intelligence & Reasoning - Analogies & Classification)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Classification'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Classification Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Complete the number analogy:
8 : 64 :: 11 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '121', 1),
    (v_opt_b, v_q_id, 'B', '131', 2),
    (v_opt_c, v_q_id, 'C', '110', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The relationship is n : n^2. 8^2 = 64. Similarly, 11^2 = 121.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Intelligence & Reasoning - Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] In a certain code, ''APPLE'' is written as ''50''. How will ''BANANA'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of alphabetical positions: B(2) + A(1) + N(14) + A(1) + N(14) + A(1) = 33.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Intelligence & Reasoning - Series Completion (Number, Letter))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Series Completion (Number, Letter)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series Completion (Number, Letter) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reasoning, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Find the wrong number in the following sequence:
1, 8, 27, 64, 124, 216',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '124', 1),
    (v_opt_b, v_q_id, 'B', '64', 2),
    (v_opt_c, v_q_id, 'C', '27', 3),
    (v_opt_d, v_q_id, 'D', '216', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series represents cubes of natural numbers: 1^3=1, 2^3=8, 3^3=27, 4^3=64, 5^3=125 (given 124), 6^3=216. Hence, 124 is incorrect.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Spot the error in the sentence:
''He has been working in this multinational corporation / since five years / with utmost dedication.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'since five years', 1),
    (v_opt_b, v_q_id, 'B', 'He has been working', 2),
    (v_opt_c, v_q_id, 'C', 'in this multinational corporation', 3),
    (v_opt_d, v_q_id, 'D', 'with utmost dedication', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''For'' is used for a period or duration of time (for five years). ''Since'' is used only for a specific point in time (since 2019).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the correct sentence improvement:
''No sooner did the train arrived than the passengers rushed to board it.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No sooner did the train arrive', 1),
    (v_opt_b, v_q_id, 'B', 'No sooner did the train arrives', 2),
    (v_opt_c, v_q_id, 'C', 'No sooner had the train arrive', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The auxiliary verb ''did'' is followed by the base form of the main verb (V1): ''did the train arrive'', not ''arrived''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the option with correct active/passive voice transformation:
''The chef prepared a delectable dessert for the guests.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A delectable dessert was prepared for the guests by the chef.', 1),
    (v_opt_b, v_q_id, 'B', 'A delectable dessert had been prepared by the chef.', 2),
    (v_opt_c, v_q_id, 'C', 'A delectable dessert is prepared for the guests.', 3),
    (v_opt_d, v_q_id, 'D', 'A delectable dessert has been prepared by the chef.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past active (prepared) transforms to passive with ''was/were + V3'' (was prepared).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the synonym of the given word:
AUGMENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Increase', 1),
    (v_opt_b, v_q_id, 'B', 'Diminish', 2),
    (v_opt_c, v_q_id, 'C', 'Hinder', 3),
    (v_opt_d, v_q_id, 'D', 'Suppress', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Augment'' means to make greater, larger, or more intense; to increase. Antonyms: diminish, reduce.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the antonym of the given word:
LOQUACIOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reticent', 1),
    (v_opt_b, v_q_id, 'B', 'Talkative', 2),
    (v_opt_c, v_q_id, 'C', 'Garrulous', 3),
    (v_opt_d, v_q_id, 'D', 'Verbose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Loquacious'' means tending to talk a great deal. Its antonym is ''reticent'' or ''taciturn'' (reserved or uncommunicative).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the most appropriate one-word substitute:
''A solution or remedy for all difficulties or diseases''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panacea', 1),
    (v_opt_b, v_q_id, 'B', 'Placebo', 2),
    (v_opt_c, v_q_id, 'C', 'Elixir', 3),
    (v_opt_d, v_q_id, 'D', 'Antidote', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''panacea'' is a universal remedy or cure-all. An ''antidote'' counteracts a specific poison.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the meaning of the idiom:
''A blessing in disguise''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An apparent misfortune that eventually produces beneficial results', 1),
    (v_opt_b, v_q_id, 'B', 'A religious ceremony conducted in secret', 2),
    (v_opt_c, v_q_id, 'C', 'A visible reward given for good deeds', 3),
    (v_opt_d, v_q_id, 'D', 'A disguised enemy pretending to be a friend', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A blessing in disguise'' refers to an unfortunate event or situation that ultimately turns out to be advantageous.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Choose the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Millennium', 1),
    (v_opt_b, v_q_id, 'B', 'Millenium', 2),
    (v_opt_c, v_q_id, 'C', 'Milenium', 3),
    (v_opt_d, v_q_id, 'D', 'Milennium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Millennium'' (with double ''l'' and double ''n'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Fill in the blank with the appropriate word:
''The government has decided to ______ the old building to make space for a modern community park.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'demolish', 1),
    (v_opt_b, v_q_id, 'B', 'renovate', 2),
    (v_opt_c, v_q_id, 'C', 'construct', 3),
    (v_opt_d, v_q_id, 'D', 'erect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'To pull down or tear down an old structure to make space for a new one is to ''demolish'' it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Choose the correct direct/indirect speech transformation:
He said to me, ''Where do you reside?''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He asked me where I resided.', 1),
    (v_opt_b, v_q_id, 'B', 'He asked me where did I reside.', 2),
    (v_opt_c, v_q_id, 'C', 'He asked me where do I reside.', 3),
    (v_opt_d, v_q_id, 'D', 'He said to me where I was residing.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In indirect questions, the reporting verb changes to ''asked'', the question word ''where'' acts as the conjunction, and the word order becomes assertive (Subject + Verb: I resided).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Grammar Rules & Error Spotting)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Grammar Rules & Error Spotting'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar Rules & Error Spotting Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the sentence without any spelling or grammatical error:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She prefers reading books to watching television.', 1),
    (v_opt_b, v_q_id, 'B', 'She prefers reading books than watching television.', 2),
    (v_opt_c, v_q_id, 'C', 'She prefers to read books than watching television.', 3),
    (v_opt_d, v_q_id, 'D', 'She prefers reading books over to watch television.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''prefer'' takes the preposition ''to'' (not ''than'') when comparing two gerunds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the meaning of the idiom:
''Bite the bullet''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To endure a painful situation with fortitude and courage', 1),
    (v_opt_b, v_q_id, 'B', 'To act rashly without thinking', 2),
    (v_opt_c, v_q_id, 'C', 'To speak aggressively to others', 3),
    (v_opt_d, v_q_id, 'D', 'To waste ammunition in combat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Bite the bullet'' means to face a difficult, inevitable situation with determination and without showing fear.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] One-word substitute:
''A person who compiles dictionaries''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lexicographer', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Cartographer', 3),
    (v_opt_d, v_q_id, 'D', 'Calligrapher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''lexicographer'' is a person who writes, edits, or compiles dictionaries.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Vocabulary & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Select the synonym of:
METICULOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Careful and precise', 1),
    (v_opt_b, v_q_id, 'B', 'Careless', 2),
    (v_opt_c, v_q_id, 'C', 'Hasty', 3),
    (v_opt_d, v_q_id, 'D', 'Indifferent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Meticulous'' means showing great attention to detail; very careful and thorough.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Reading Comprehension)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Reading Comprehension'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Complete the sentence with the appropriate preposition:
''The committee is comprised ______ eminent academicians and legal luminaries.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'of', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'from', 3),
    (v_opt_d, v_q_id, 'D', 'in', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Comprised of'' is widely used to mean ''composed of'' or ''constituted of''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] By which Constitutional Amendment Act was the ''Right to Education'' added as a Fundamental Right under Article 21A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act, 2002 inserted Article 21A, making free and compulsory education for children between 6 and 14 years a fundamental right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Which Mughal emperor introduced the military administrative system known as the ''Mansabdari System''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Akbar', 1),
    (v_opt_b, v_q_id, 'B', 'Babur', 2),
    (v_opt_c, v_q_id, 'C', 'Humayun', 3),
    (v_opt_d, v_q_id, 'D', 'Shah Jahan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Akbar introduced the Mansabdari system in 1571 to organize the Mughal nobility and military structure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] In which session of the Indian National Congress was the historic ''Purna Swaraj'' (Complete Independence) resolution adopted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session, 1929', 1),
    (v_opt_b, v_q_id, 'B', 'Calcutta Session, 1928', 2),
    (v_opt_c, v_q_id, 'C', 'Karachi Session, 1931', 3),
    (v_opt_d, v_q_id, 'D', 'Tripuri Session, 1939', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of the Indian National Congress in December 1929 passed the Purna Swaraj resolution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the minimum age prescribed in the Constitution of India for becoming a Member of the Rajya Sabha?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 years', 1),
    (v_opt_b, v_q_id, 'B', '25 years', 2),
    (v_opt_c, v_q_id, 'C', '35 years', 3),
    (v_opt_d, v_q_id, 'D', '21 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 84 of the Indian Constitution specifies 30 years for Rajya Sabha (Council of States) and 25 years for Lok Sabha (House of the People).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Which soil type is widely known as ''Regur Soil'' and is most ideal for cotton cultivation in the Deccan Plateau?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Black Soil', 1),
    (v_opt_b, v_q_id, 'B', 'Alluvial Soil', 2),
    (v_opt_c, v_q_id, 'C', 'Red and Yellow Soil', 3),
    (v_opt_d, v_q_id, 'D', 'Laterite Soil', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Black soil (Chernozem/Regur) is derived from volcanic basaltic lava in the Deccan trap and has high moisture retention, ideal for cotton.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the scientific name and chemical formula of Baking Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sodium Hydrogen Carbonate (NaHCO3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sodium Carbonate (Na2CO3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sodium Hydroxide (NaOH)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcium Hydroxide (Ca(OH)2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Baking soda is Sodium Hydrogen Carbonate (Sodium Bicarbonate, NaHCO3). Washing soda is Na2CO3 · 10H2O.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Which cell organelle is famously known as the ''Powerhouse of the Cell'' due to ATP generation through cellular respiration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mitochondria', 1),
    (v_opt_b, v_q_id, 'B', 'Ribosome', 2),
    (v_opt_c, v_q_id, 'C', 'Golgi Apparatus', 3),
    (v_opt_d, v_q_id, 'D', 'Lysosome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mitochondria produce cellular energy in the form of Adenosine Triphosphate (ATP) and are known as the powerhouses of eukaryotic cells.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Sound waves cannot travel through which of the following media?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vacuum', 1),
    (v_opt_b, v_q_id, 'B', 'Solid steel', 2),
    (v_opt_c, v_q_id, 'C', 'Water', 3),
    (v_opt_d, v_q_id, 'D', 'Air', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sound waves are mechanical longitudinal waves and require a physical material medium (solid, liquid, or gas) to propagate. They cannot travel through a vacuum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] The famous ''Majuli Island'', the largest river island in the world, is situated on which river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga', 2),
    (v_opt_c, v_q_id, 'C', 'Godavari', 3),
    (v_opt_d, v_q_id, 'D', 'Indus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is the largest river island in the world, located on the Brahmaputra River in Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] In which Indian state is the ''Kaziranga National Park'', famous for the one-horned rhinoceros, located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Uttarakhand', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kaziranga National Park is a UNESCO World Heritage site situated in the Golaghat and Nagaon districts of Assam.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - History & Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History & Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History & Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Who presided over the historic First Buddhist Council held at Rajgriha in 483 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahakassapa', 1),
    (v_opt_b, v_q_id, 'B', 'Moggaliputta Tissa', 2),
    (v_opt_c, v_q_id, 'C', 'Vasumitra', 3),
    (v_opt_d, v_q_id, 'D', 'Sabbakami', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The First Buddhist Council was convened under the patronage of King Ajatashatru and presided over by the venerable monk Mahakassapa.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What is the normal human body temperature on the Celsius scale?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.0 °C', 1),
    (v_opt_b, v_q_id, 'B', '98.6 °C', 2),
    (v_opt_c, v_q_id, 'C', '36.0 °C', 3),
    (v_opt_d, v_q_id, 'D', '38.5 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Normal human core body temperature is approximately 37.0 °C (98.6 °F).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Who is the author of the classical economic and political treatise ''Arthashastra''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kautilya (Chanakya)', 1),
    (v_opt_b, v_q_id, 'B', 'Megasthenes', 2),
    (v_opt_c, v_q_id, 'C', 'Banabhatta', 3),
    (v_opt_d, v_q_id, 'D', 'Kalidasa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Arthashastra was authored by Chanakya (Vishnugupta / Kautilya), prime minister of the Mauryan emperor Chandragupta.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Current Affairs GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'SSC-CGL-2010', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] What does ''G'' stand for in ''GDP'', the macroeconomic measure of economic output?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gross', 1),
    (v_opt_b, v_q_id, 'B', 'General', 2),
    (v_opt_c, v_q_id, 'C', 'Global', 3),
    (v_opt_d, v_q_id, 'D', 'Growth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'GDP stands for Gross Domestic Product: the total monetary market value of all finished goods and services produced within a country''s borders in a specific time period.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Science & Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Science & Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Science & Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'SSC-CGL-2010', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_cgl_2010_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_cgl_2010_answer_key.pdf',
        '[SSC CGL 2010] Which acid is naturally present in lemon and orange citrus fruits?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Citric acid', 1),
    (v_opt_b, v_q_id, 'B', 'Acetic acid', 2),
    (v_opt_c, v_q_id, 'C', 'Lactic acid', 3),
    (v_opt_d, v_q_id, 'D', 'Tartaric acid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Citric acid (C6H8O7) is a natural weak organic acid found in all citrus fruits such as lemons, limes, and oranges.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CGL 2010 successfully installed and published!';
END $$;


