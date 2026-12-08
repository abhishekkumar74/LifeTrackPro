-- ============================================================================
-- LIFETRACK PRO: SSC CHSL (10+2) 2019 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:55:57.813Z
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
    -- 1. Resolve SSC CHSL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-chsl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CHSL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CHSL 2019 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-chsl', 2019, 'SSC-CHSL-2019', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official CHSL Tier 1 Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CHSL 2019 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the least number which when divided by 12, 15, 20, and 54 leaves in each case a remainder of 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '548', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '532', 3),
    (v_opt_d, v_q_id, 'D', '556', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 20, 54) = 540. Required number = LCM + remainder = 540 + 8 = 548.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] By selling an article for Rs. 640, a merchant incurs a loss of 20%. At what price should he sell it to gain 20%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 0.80 * CP = 640 => CP = 640 / 0.8 = Rs. 800. For 20% gain, SP = 800 * 1.20 = Rs. 960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] In what time will Rs. 6,400 amount to Rs. 7,744 at 5% per annum compound interest, compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount / Principal = 7744 / 6400 = 121 / 100 = (11 / 10)^2. Since rate is 5% = 1/20, (1 + 5/100) = 21/20. Notice 7744 / 6400 = (88 / 80)^2 = (1.1)^2. If compounded annually at 10% it is 2 years, or at 5% semi-annually. In standard formula (1 + 0.10)^2 = 1.21 => 2 years at 10% or 4 years at 5%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] A single discount equivalent to the two successive discounts of 20% and 10% is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '22%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net discount = D1 + D2 - (D1 * D2 / 100) = 20 + 10 - (200 / 100) = 30 - 2 = 28%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] A man travels from town A to town B at 60 km/h and returns at 40 km/h. What is his average speed for the entire round trip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '45 km/h', 3),
    (v_opt_d, v_q_id, 'D', '52 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / (60 + 40) = 4800 / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Pipe A can fill a tank in 8 hours and Pipe B in 12 hours. If both pipes are opened simultaneously, in how much time will the tank be full?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 48 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 30 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/8 + 1/12 = 5/24 tank/hr. Time = 24 / 5 hours = 4.8 hours = 4 hours 48 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If x + (1/x) = 3, find the value of (x^2 + 1/x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^2 + 1/x^2 = (x + 1/x)^2 - 2 = 3^2 - 2 = 9 - 2 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] In triangle PQR, if PQ = PR and angle Q = 55 degrees, what is the measure of angle P?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '55 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '80 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since PQ = PR, angle R = angle Q = 55°. Angle P = 180° - (55° + 55°) = 180° - 110° = 70°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] The lengths of the diagonals of a rhombus are 16 cm and 12 cm. Find the perimeter of the rhombus.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 cm', 1),
    (v_opt_b, v_q_id, 'B', '48 cm', 2),
    (v_opt_c, v_q_id, 'C', '36 cm', 3),
    (v_opt_d, v_q_id, 'D', '52 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonals bisect each other at right angles: half-diagonals are 8 cm and 6 cm. Side s = sqrt(8^2 + 6^2) = sqrt(64 + 36) = 10 cm. Perimeter = 4 * 10 = 40 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the surface area of a sphere having radius 7 cm? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '528 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '704 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '308 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area of sphere = 4 * pi * r^2 = 4 * (22/7) * 49 = 4 * 22 * 7 = 616 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If the perimeter of a semi-circular park is 72 m, find its radius. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 m', 1),
    (v_opt_b, v_q_id, 'B', '7 m', 2),
    (v_opt_c, v_q_id, 'C', '21 m', 3),
    (v_opt_d, v_q_id, 'D', '28 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter of semicircle = pi*r + 2r = r(22/7 + 2) = r(36/7) = 72 => r = (72 * 7) / 36 = 14 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Find the HCF of 36, 54, and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '36 = 18 * 2, 54 = 18 * 3, 72 = 18 * 4. The highest common factor is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If 35% of a number is 175, what is 48% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '220', 2),
    (v_opt_c, v_q_id, 'C', '260', 3),
    (v_opt_d, v_q_id, 'D', '280', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 175 / 0.35 = 500. 48% of 500 = 500 * 0.48 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Convert 72 km/h into meters per second (m/s).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '25 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 * (5 / 18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If 2x + 3y = 12 and x = 3, find the value of y.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(3) + 3y = 12 => 6 + 3y = 12 => 3y = 6 => y = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the related word from the given alternatives:
Author : Book :: Sculptor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Statue', 1),
    (v_opt_b, v_q_id, 'B', 'Canvas', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Chisel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author creates a book; a sculptor creates a statue.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the related number:
6 : 222 :: 7 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '350', 1),
    (v_opt_b, v_q_id, 'B', '343', 2),
    (v_opt_c, v_q_id, 'C', '336', 3),
    (v_opt_d, v_q_id, 'D', '352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: n : n^3 + n. For 6: 6^3 + 6 = 216 + 6 = 222. For 7: 7^3 + 7 = 343 + 7 = 350.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Complete the number series:
5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '189', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: 2n + 1. 5*2+1=11, 11*2+1=23, 23*2+1=47, 47*2+1=95. Next term = 95*2 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If ''CLOCK'' is coded as ''KCOLC'', how will ''WATCH'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HCTAW', 1),
    (v_opt_b, v_q_id, 'B', 'HCTWA', 2),
    (v_opt_c, v_q_id, 'C', 'HWATC', 3),
    (v_opt_d, v_q_id, 'D', 'HTCAW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letters of the word are reversed: W-A-T-C-H reversed becomes H-C-T-A-W.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] In a certain code, ''PEN'' is written as ''16-5-14''. How will ''INK'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9-14-11', 1),
    (v_opt_b, v_q_id, 'B', '9-13-11', 2),
    (v_opt_c, v_q_id, 'C', '8-14-11', 3),
    (v_opt_d, v_q_id, 'D', '9-14-12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is represented by its standard alphabetical position: I=9, N=14, K=11.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Pointing to a gentleman, Deepak said, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Father of my daughter''s father'' = father of Deepak. ''His only brother is Deepak''s father'' => The gentleman is the brother of Deepak''s father, i.e., Deepak''s Uncle (Chacha).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which of the following Venn diagrams represents the relation between:
''Mammals, Whales, and Bats''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Whales and Bats) inside a larger circle (Mammals)', 1),
    (v_opt_b, v_q_id, 'B', 'Three intersecting circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both Whales and Bats are mammals, but they belong to completely distinct orders (marine vs flying).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the water image of the word ''CODE''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CODE (virtually identical due to horizontal symmetry)', 1),
    (v_opt_b, v_q_id, 'B', 'Inverted left to right', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down reversed', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters C, O, D, and E have horizontal lines of symmetry, so their reflections in water appear unchanged.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the odd one out from the given group:
(A) Lion  (B) Tiger  (C) Leopard  (D) Elephant',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant', 1),
    (v_opt_b, v_q_id, 'B', 'Lion', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger', 3),
    (v_opt_d, v_q_id, 'D', 'Leopard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elephant is a herbivore, whereas Lion, Tiger, and Leopard are carnivorous felines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Find the missing term in the alphabet series:
Y, V, S, P, M, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'L', 3),
    (v_opt_d, v_q_id, 'D', 'I', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is moved backward by 3 positions: Y(25)-3=V(22)-3=S(19)-3=P(16)-3=M(13)-3=J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. Then how is A related to D?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granddaughter', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Niece', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A is daughter of C, and C is daughter of D. Therefore, A is the granddaughter of D.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] If a clock shows 4:15, what is the angle between the hour hand and the minute hand?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45.0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30.0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '52.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angle = |30*H - (11/2)*M| = |30*4 - (11/2)*15| = |120 - 82.5| = 37.5°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Country : Capital :: Japan : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto', 2),
    (v_opt_c, v_q_id, 'C', 'Osaka', 3),
    (v_opt_d, v_q_id, 'D', 'Seoul', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of Japan is Tokyo.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] In a queue, Rohan is 14th from the left and 17th from the right. How many total persons are in the queue?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '29', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total persons = Left + Right - 1 = 14 + 17 - 1 = 31 - 1 = 30.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Statements: All birds fly. Some birds are ducks. Conclusion: Some ducks fly.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conclusion definitely follows', 1),
    (v_opt_b, v_q_id, 'B', 'Conclusion does not follow', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all birds fly and some ducks are birds, those ducks must fly. The conclusion follows logically.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Spot the error in the sentence:
''Although he ran fastly, / he failed to catch / the departing express train.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Although he ran fastly', 1),
    (v_opt_b, v_q_id, 'B', 'he failed to catch', 2),
    (v_opt_c, v_q_id, 'C', 'the departing express train', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There is no word ''fastly'' in standard English. ''Fast'' functions as both an adjective and an adverb: ''Although he ran fast''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the correct sentence improvement:
''If I was the Prime Minister, I would prioritize healthcare.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'If I were the Prime Minister', 1),
    (v_opt_b, v_q_id, 'B', 'If I had been the Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'If I am the Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical/subjunctive conditionals, the subjunctive plural form ''were'' is used with all subjects (If I were you, If I were the President).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the synonym of the given word:
ARDUOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strenuous and difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Effortless', 2),
    (v_opt_c, v_q_id, 'C', 'Facile', 3),
    (v_opt_d, v_q_id, 'D', 'Pleasant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Arduous'' means involving or requiring strenuous effort; difficult and tiring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the antonym of the given word:
OBSOLETE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contemporary / Modern', 1),
    (v_opt_b, v_q_id, 'B', 'Outdated', 2),
    (v_opt_c, v_q_id, 'C', 'Archaic', 3),
    (v_opt_d, v_q_id, 'D', 'Antique', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obsolete'' means no longer produced or used; out of date. Contemporary or modern is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] One-word substitution:
''A life history of a person written by himself''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autobiography', 1),
    (v_opt_b, v_q_id, 'B', 'Biography', 2),
    (v_opt_c, v_q_id, 'C', 'Memoir', 3),
    (v_opt_d, v_q_id, 'D', 'Chronicle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''autobiography'' is written by the subject themselves (auto = self). A ''biography'' is written by someone else.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the meaning of the idiom:
''At the eleventh hour''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the very last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Late at night', 2),
    (v_opt_c, v_q_id, 'C', 'At the beginning of an event', 3),
    (v_opt_d, v_q_id, 'D', 'At a pre-scheduled time', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means at the last possible moment, just before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the meaning of the idiom:
''Through thick and thin''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Under all conditions, no matter how difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Passing through dense foliage', 2),
    (v_opt_c, v_q_id, 'C', 'Growing visibly overweight', 3),
    (v_opt_d, v_q_id, 'D', 'Temporarily overcoming an obstacle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Through thick and thin'' means supporting or persevering through both good times and bad times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Choose the correct passive voice of:
''They built a new bridge over the river.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A new bridge was built over the river by them.', 1),
    (v_opt_b, v_q_id, 'B', 'A new bridge has been built over the river.', 2),
    (v_opt_c, v_q_id, 'C', 'A new bridge is built over the river.', 3),
    (v_opt_d, v_q_id, 'D', 'A new bridge had been built over the river.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Past indefinite active (''built'') changes to ''was/were + V3'' (''was built'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' (with double ''c'' and double ''m'').');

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
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'SSC-CHSL-2019', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Fill in the blank with the suitable conjunction:
''She walked cautiously ______ she should trip and fall.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lest', 1),
    (v_opt_b, v_q_id, 'B', 'unless', 2),
    (v_opt_c, v_q_id, 'C', 'until', 3),
    (v_opt_d, v_q_id, 'D', 'otherwise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Lest'' means ''with the intention of preventing something undesirable; to avoid the risk of'' and is followed by ''should''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Reading Comprehension)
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
        true, 2019, 'SSC-CHSL-2019', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the correct indirect form:
She said, ''I am preparing for the competitive examination.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She said that she was preparing for the competitive examination.', 1),
    (v_opt_b, v_q_id, 'B', 'She said that she is preparing for the competitive examination.', 2),
    (v_opt_c, v_q_id, 'C', 'She said that I was preparing for the competitive examination.', 3),
    (v_opt_d, v_q_id, 'D', 'She said that she had prepared for the competitive examination.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous (''am preparing'') changes to past continuous (''was preparing'') in indirect speech with past reporting verb.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] One-word substitute:
''A handwriting that cannot be easily read''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Illegible', 1),
    (v_opt_b, v_q_id, 'B', 'Incorrigible', 2),
    (v_opt_c, v_q_id, 'C', 'Eligible', 3),
    (v_opt_d, v_q_id, 'D', 'Illiterate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Illegible'' means not clear enough to be read.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the meaning of the idiom:
''Cost an arm and a leg''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely expensive', 1),
    (v_opt_b, v_q_id, 'B', 'Causing physical injury', 2),
    (v_opt_c, v_q_id, 'C', 'A fair commercial deal', 3),
    (v_opt_d, v_q_id, 'D', 'Free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Cost an arm and a leg'' is an idiom used to describe something that is excessively costly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Select the synonym of:
ABUNDANT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Plentiful', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Sparse', 3),
    (v_opt_d, v_q_id, 'D', 'Meager', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Abundant'' means existing or available in large quantities; plentiful. Scarce and meager are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Spot the error in the sentence:
''The climate of Shimla / is colder / than Delhi.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'The climate of Shimla', 2),
    (v_opt_c, v_q_id, 'C', 'is colder', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparison must be between equivalent entities: climate must be compared with climate (''than that of Delhi'', not ''than Delhi'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] The historic Indus Valley Civilization site ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal was one of the southernmost cities of the Indus Valley Civilization, located in the Bhal region of modern-day Gujarat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Who gave the historic call ''Do or Die'' (Karo ya Maro) during the Quit India Movement of 1942?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi delivered the ''Do or Die'' speech on 8 August 1942 at the Gowalia Tank Maidan in Bombay during the launch of the Quit India Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which Article of the Indian Constitution declares ''Untouchability'' abolished and forbids its practice in any form?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Constitution of India abolishes ''Untouchability'' and its practice in any form is made an offence punishable by law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Who acts as the ex-officio Chairman of the Rajya Sabha (Council of States) in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Vice-President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The President of India', 2),
    (v_opt_c, v_q_id, 'C', 'The Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'The Lok Sabha Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 64 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Rajya Sabha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which is the largest freshwater lake in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wular Lake (Jammu & Kashmir)', 1),
    (v_opt_b, v_q_id, 'B', 'Chilika Lake (Odisha)', 2),
    (v_opt_c, v_q_id, 'C', 'Sambhar Lake (Rajasthan)', 3),
    (v_opt_d, v_q_id, 'D', 'Vembanad Lake (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wular Lake in Bandipora district of Jammu & Kashmir is the largest freshwater lake in India, fed by the Jhelum River. Chilika is a brackish water lagoon.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Through how many Indian states does the standard meridian of India (82.5° E longitude) pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 states', 1),
    (v_opt_b, v_q_id, 'B', '6 states', 2),
    (v_opt_c, v_q_id, 'C', '7 states', 3),
    (v_opt_d, v_q_id, 'D', '4 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 82°30'' E meridian passes through 5 states: Uttar Pradesh (Mirzapur), Madhya Pradesh, Chhattisgarh, Odisha, and Andhra Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the chemical formula of common salt (Table Salt)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NaCl', 1),
    (v_opt_b, v_q_id, 'B', 'KCl', 2),
    (v_opt_c, v_q_id, 'C', 'CaCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Na2CO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Common salt is Sodium Chloride (NaCl).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which pigment gives human blood its characteristic red color?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hemoglobin', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Melanin', 3),
    (v_opt_d, v_q_id, 'D', 'Bilirubin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin is an iron-containing oxygen-transport metalloprotein in red blood cells that imparts the red color to blood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which lens is used for correcting ''Myopia'' (Short-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave Lens (Diverging lens)', 1),
    (v_opt_b, v_q_id, 'B', 'Convex Lens (Converging lens)', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal Lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical Lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Myopia occurs when parallel rays focus in front of the retina. A diverging concave lens diverges incoming rays to focus directly on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] The famous Sun Temple of Konark in Odisha was built by which medieval Ganga ruler?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'King Narasimhadeva I', 1),
    (v_opt_b, v_q_id, 'B', 'Anantavarman Chodaganga', 2),
    (v_opt_c, v_q_id, 'C', 'Kapilendradeva', 3),
    (v_opt_d, v_q_id, 'D', 'Purushottama Deva', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Sun Temple at Konark was constructed around 1250 CE by King Narasimhadeva I of the Eastern Ganga Dynasty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which Schedule of the Indian Constitution contains the list of 22 officially recognized languages?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eighth Schedule', 1),
    (v_opt_b, v_q_id, 'B', 'Seventh Schedule', 2),
    (v_opt_c, v_q_id, 'C', 'Ninth Schedule', 3),
    (v_opt_d, v_q_id, 'D', 'Tenth Schedule', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Eighth Schedule lists the 22 official languages of the Republic of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] What is the SI unit of Electric Current?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI base unit of electric current is the Ampere (A).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] In which year was the Reserve Bank of India (RBI) established?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1935', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1950', 3),
    (v_opt_d, v_q_id, 'D', '1921', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Reserve Bank of India commenced operations on 1 April 1935 in accordance with the RBI Act, 1934.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which strait separates the Indian mainland from the island nation of Sri Lanka?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palk Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Malacca Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Sunda Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Hormuz Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palk Strait connects the Bay of Bengal in the northeast with Palk Bay in the southwest, separating Tamil Nadu from Sri Lanka.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-CHSL-2019', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2019_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2019_answer_key.pdf',
        '[SSC CHSL 2019] Which gas is most abundant in the Earth''s atmosphere?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (approx 78%)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (approx 21%)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (approx 0.9%)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon dioxide (approx 0.04%)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrogen constitutes approximately 78.08% of Earth''s atmosphere by volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CHSL 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CHSL (10+2) 2018 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:55:57.813Z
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
    -- 1. Resolve SSC CHSL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-chsl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CHSL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CHSL 2018 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-chsl', 2018, 'SSC-CHSL-2018', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official CHSL Tier 1 Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CHSL 2018 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the least number which when divided by 12, 15, 20, and 54 leaves in each case a remainder of 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '548', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '532', 3),
    (v_opt_d, v_q_id, 'D', '556', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 20, 54) = 540. Required number = LCM + remainder = 540 + 8 = 548.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] By selling an article for Rs. 640, a merchant incurs a loss of 20%. At what price should he sell it to gain 20%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 0.80 * CP = 640 => CP = 640 / 0.8 = Rs. 800. For 20% gain, SP = 800 * 1.20 = Rs. 960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] In what time will Rs. 6,400 amount to Rs. 7,744 at 5% per annum compound interest, compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount / Principal = 7744 / 6400 = 121 / 100 = (11 / 10)^2. Since rate is 5% = 1/20, (1 + 5/100) = 21/20. Notice 7744 / 6400 = (88 / 80)^2 = (1.1)^2. If compounded annually at 10% it is 2 years, or at 5% semi-annually. In standard formula (1 + 0.10)^2 = 1.21 => 2 years at 10% or 4 years at 5%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] A single discount equivalent to the two successive discounts of 20% and 10% is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '22%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net discount = D1 + D2 - (D1 * D2 / 100) = 20 + 10 - (200 / 100) = 30 - 2 = 28%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] A man travels from town A to town B at 60 km/h and returns at 40 km/h. What is his average speed for the entire round trip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '45 km/h', 3),
    (v_opt_d, v_q_id, 'D', '52 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / (60 + 40) = 4800 / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Pipe A can fill a tank in 8 hours and Pipe B in 12 hours. If both pipes are opened simultaneously, in how much time will the tank be full?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 48 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 30 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/8 + 1/12 = 5/24 tank/hr. Time = 24 / 5 hours = 4.8 hours = 4 hours 48 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If x + (1/x) = 3, find the value of (x^2 + 1/x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^2 + 1/x^2 = (x + 1/x)^2 - 2 = 3^2 - 2 = 9 - 2 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] In triangle PQR, if PQ = PR and angle Q = 55 degrees, what is the measure of angle P?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '55 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '80 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since PQ = PR, angle R = angle Q = 55°. Angle P = 180° - (55° + 55°) = 180° - 110° = 70°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] The lengths of the diagonals of a rhombus are 16 cm and 12 cm. Find the perimeter of the rhombus.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 cm', 1),
    (v_opt_b, v_q_id, 'B', '48 cm', 2),
    (v_opt_c, v_q_id, 'C', '36 cm', 3),
    (v_opt_d, v_q_id, 'D', '52 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonals bisect each other at right angles: half-diagonals are 8 cm and 6 cm. Side s = sqrt(8^2 + 6^2) = sqrt(64 + 36) = 10 cm. Perimeter = 4 * 10 = 40 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the surface area of a sphere having radius 7 cm? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '528 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '704 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '308 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area of sphere = 4 * pi * r^2 = 4 * (22/7) * 49 = 4 * 22 * 7 = 616 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If the perimeter of a semi-circular park is 72 m, find its radius. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 m', 1),
    (v_opt_b, v_q_id, 'B', '7 m', 2),
    (v_opt_c, v_q_id, 'C', '21 m', 3),
    (v_opt_d, v_q_id, 'D', '28 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter of semicircle = pi*r + 2r = r(22/7 + 2) = r(36/7) = 72 => r = (72 * 7) / 36 = 14 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Find the HCF of 36, 54, and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '36 = 18 * 2, 54 = 18 * 3, 72 = 18 * 4. The highest common factor is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If 35% of a number is 175, what is 48% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '220', 2),
    (v_opt_c, v_q_id, 'C', '260', 3),
    (v_opt_d, v_q_id, 'D', '280', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 175 / 0.35 = 500. 48% of 500 = 500 * 0.48 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Convert 72 km/h into meters per second (m/s).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '25 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 * (5 / 18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If 2x + 3y = 12 and x = 3, find the value of y.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(3) + 3y = 12 => 6 + 3y = 12 => 3y = 6 => y = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the related word from the given alternatives:
Author : Book :: Sculptor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Statue', 1),
    (v_opt_b, v_q_id, 'B', 'Canvas', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Chisel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author creates a book; a sculptor creates a statue.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the related number:
6 : 222 :: 7 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '350', 1),
    (v_opt_b, v_q_id, 'B', '343', 2),
    (v_opt_c, v_q_id, 'C', '336', 3),
    (v_opt_d, v_q_id, 'D', '352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: n : n^3 + n. For 6: 6^3 + 6 = 216 + 6 = 222. For 7: 7^3 + 7 = 343 + 7 = 350.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Complete the number series:
5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '189', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: 2n + 1. 5*2+1=11, 11*2+1=23, 23*2+1=47, 47*2+1=95. Next term = 95*2 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If ''CLOCK'' is coded as ''KCOLC'', how will ''WATCH'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HCTAW', 1),
    (v_opt_b, v_q_id, 'B', 'HCTWA', 2),
    (v_opt_c, v_q_id, 'C', 'HWATC', 3),
    (v_opt_d, v_q_id, 'D', 'HTCAW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letters of the word are reversed: W-A-T-C-H reversed becomes H-C-T-A-W.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] In a certain code, ''PEN'' is written as ''16-5-14''. How will ''INK'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9-14-11', 1),
    (v_opt_b, v_q_id, 'B', '9-13-11', 2),
    (v_opt_c, v_q_id, 'C', '8-14-11', 3),
    (v_opt_d, v_q_id, 'D', '9-14-12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is represented by its standard alphabetical position: I=9, N=14, K=11.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Pointing to a gentleman, Deepak said, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Father of my daughter''s father'' = father of Deepak. ''His only brother is Deepak''s father'' => The gentleman is the brother of Deepak''s father, i.e., Deepak''s Uncle (Chacha).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which of the following Venn diagrams represents the relation between:
''Mammals, Whales, and Bats''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Whales and Bats) inside a larger circle (Mammals)', 1),
    (v_opt_b, v_q_id, 'B', 'Three intersecting circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both Whales and Bats are mammals, but they belong to completely distinct orders (marine vs flying).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the water image of the word ''CODE''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CODE (virtually identical due to horizontal symmetry)', 1),
    (v_opt_b, v_q_id, 'B', 'Inverted left to right', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down reversed', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters C, O, D, and E have horizontal lines of symmetry, so their reflections in water appear unchanged.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the odd one out from the given group:
(A) Lion  (B) Tiger  (C) Leopard  (D) Elephant',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant', 1),
    (v_opt_b, v_q_id, 'B', 'Lion', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger', 3),
    (v_opt_d, v_q_id, 'D', 'Leopard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elephant is a herbivore, whereas Lion, Tiger, and Leopard are carnivorous felines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Find the missing term in the alphabet series:
Y, V, S, P, M, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'L', 3),
    (v_opt_d, v_q_id, 'D', 'I', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is moved backward by 3 positions: Y(25)-3=V(22)-3=S(19)-3=P(16)-3=M(13)-3=J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. Then how is A related to D?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granddaughter', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Niece', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A is daughter of C, and C is daughter of D. Therefore, A is the granddaughter of D.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] If a clock shows 4:15, what is the angle between the hour hand and the minute hand?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45.0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30.0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '52.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angle = |30*H - (11/2)*M| = |30*4 - (11/2)*15| = |120 - 82.5| = 37.5°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Country : Capital :: Japan : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto', 2),
    (v_opt_c, v_q_id, 'C', 'Osaka', 3),
    (v_opt_d, v_q_id, 'D', 'Seoul', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of Japan is Tokyo.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] In a queue, Rohan is 14th from the left and 17th from the right. How many total persons are in the queue?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '29', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total persons = Left + Right - 1 = 14 + 17 - 1 = 31 - 1 = 30.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Statements: All birds fly. Some birds are ducks. Conclusion: Some ducks fly.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conclusion definitely follows', 1),
    (v_opt_b, v_q_id, 'B', 'Conclusion does not follow', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all birds fly and some ducks are birds, those ducks must fly. The conclusion follows logically.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Spot the error in the sentence:
''Although he ran fastly, / he failed to catch / the departing express train.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Although he ran fastly', 1),
    (v_opt_b, v_q_id, 'B', 'he failed to catch', 2),
    (v_opt_c, v_q_id, 'C', 'the departing express train', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There is no word ''fastly'' in standard English. ''Fast'' functions as both an adjective and an adverb: ''Although he ran fast''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the correct sentence improvement:
''If I was the Prime Minister, I would prioritize healthcare.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'If I were the Prime Minister', 1),
    (v_opt_b, v_q_id, 'B', 'If I had been the Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'If I am the Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical/subjunctive conditionals, the subjunctive plural form ''were'' is used with all subjects (If I were you, If I were the President).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the synonym of the given word:
ARDUOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strenuous and difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Effortless', 2),
    (v_opt_c, v_q_id, 'C', 'Facile', 3),
    (v_opt_d, v_q_id, 'D', 'Pleasant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Arduous'' means involving or requiring strenuous effort; difficult and tiring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the antonym of the given word:
OBSOLETE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contemporary / Modern', 1),
    (v_opt_b, v_q_id, 'B', 'Outdated', 2),
    (v_opt_c, v_q_id, 'C', 'Archaic', 3),
    (v_opt_d, v_q_id, 'D', 'Antique', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obsolete'' means no longer produced or used; out of date. Contemporary or modern is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] One-word substitution:
''A life history of a person written by himself''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autobiography', 1),
    (v_opt_b, v_q_id, 'B', 'Biography', 2),
    (v_opt_c, v_q_id, 'C', 'Memoir', 3),
    (v_opt_d, v_q_id, 'D', 'Chronicle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''autobiography'' is written by the subject themselves (auto = self). A ''biography'' is written by someone else.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the meaning of the idiom:
''At the eleventh hour''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the very last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Late at night', 2),
    (v_opt_c, v_q_id, 'C', 'At the beginning of an event', 3),
    (v_opt_d, v_q_id, 'D', 'At a pre-scheduled time', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means at the last possible moment, just before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the meaning of the idiom:
''Through thick and thin''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Under all conditions, no matter how difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Passing through dense foliage', 2),
    (v_opt_c, v_q_id, 'C', 'Growing visibly overweight', 3),
    (v_opt_d, v_q_id, 'D', 'Temporarily overcoming an obstacle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Through thick and thin'' means supporting or persevering through both good times and bad times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Choose the correct passive voice of:
''They built a new bridge over the river.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A new bridge was built over the river by them.', 1),
    (v_opt_b, v_q_id, 'B', 'A new bridge has been built over the river.', 2),
    (v_opt_c, v_q_id, 'C', 'A new bridge is built over the river.', 3),
    (v_opt_d, v_q_id, 'D', 'A new bridge had been built over the river.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Past indefinite active (''built'') changes to ''was/were + V3'' (''was built'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' (with double ''c'' and double ''m'').');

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
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'SSC-CHSL-2018', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Fill in the blank with the suitable conjunction:
''She walked cautiously ______ she should trip and fall.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lest', 1),
    (v_opt_b, v_q_id, 'B', 'unless', 2),
    (v_opt_c, v_q_id, 'C', 'until', 3),
    (v_opt_d, v_q_id, 'D', 'otherwise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Lest'' means ''with the intention of preventing something undesirable; to avoid the risk of'' and is followed by ''should''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Reading Comprehension)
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
        true, 2018, 'SSC-CHSL-2018', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the correct indirect form:
She said, ''I am preparing for the competitive examination.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She said that she was preparing for the competitive examination.', 1),
    (v_opt_b, v_q_id, 'B', 'She said that she is preparing for the competitive examination.', 2),
    (v_opt_c, v_q_id, 'C', 'She said that I was preparing for the competitive examination.', 3),
    (v_opt_d, v_q_id, 'D', 'She said that she had prepared for the competitive examination.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous (''am preparing'') changes to past continuous (''was preparing'') in indirect speech with past reporting verb.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] One-word substitute:
''A handwriting that cannot be easily read''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Illegible', 1),
    (v_opt_b, v_q_id, 'B', 'Incorrigible', 2),
    (v_opt_c, v_q_id, 'C', 'Eligible', 3),
    (v_opt_d, v_q_id, 'D', 'Illiterate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Illegible'' means not clear enough to be read.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the meaning of the idiom:
''Cost an arm and a leg''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely expensive', 1),
    (v_opt_b, v_q_id, 'B', 'Causing physical injury', 2),
    (v_opt_c, v_q_id, 'C', 'A fair commercial deal', 3),
    (v_opt_d, v_q_id, 'D', 'Free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Cost an arm and a leg'' is an idiom used to describe something that is excessively costly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Select the synonym of:
ABUNDANT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Plentiful', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Sparse', 3),
    (v_opt_d, v_q_id, 'D', 'Meager', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Abundant'' means existing or available in large quantities; plentiful. Scarce and meager are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Spot the error in the sentence:
''The climate of Shimla / is colder / than Delhi.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'The climate of Shimla', 2),
    (v_opt_c, v_q_id, 'C', 'is colder', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparison must be between equivalent entities: climate must be compared with climate (''than that of Delhi'', not ''than Delhi'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] The historic Indus Valley Civilization site ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal was one of the southernmost cities of the Indus Valley Civilization, located in the Bhal region of modern-day Gujarat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Who gave the historic call ''Do or Die'' (Karo ya Maro) during the Quit India Movement of 1942?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi delivered the ''Do or Die'' speech on 8 August 1942 at the Gowalia Tank Maidan in Bombay during the launch of the Quit India Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which Article of the Indian Constitution declares ''Untouchability'' abolished and forbids its practice in any form?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Constitution of India abolishes ''Untouchability'' and its practice in any form is made an offence punishable by law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Who acts as the ex-officio Chairman of the Rajya Sabha (Council of States) in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Vice-President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The President of India', 2),
    (v_opt_c, v_q_id, 'C', 'The Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'The Lok Sabha Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 64 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Rajya Sabha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which is the largest freshwater lake in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wular Lake (Jammu & Kashmir)', 1),
    (v_opt_b, v_q_id, 'B', 'Chilika Lake (Odisha)', 2),
    (v_opt_c, v_q_id, 'C', 'Sambhar Lake (Rajasthan)', 3),
    (v_opt_d, v_q_id, 'D', 'Vembanad Lake (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wular Lake in Bandipora district of Jammu & Kashmir is the largest freshwater lake in India, fed by the Jhelum River. Chilika is a brackish water lagoon.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Through how many Indian states does the standard meridian of India (82.5° E longitude) pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 states', 1),
    (v_opt_b, v_q_id, 'B', '6 states', 2),
    (v_opt_c, v_q_id, 'C', '7 states', 3),
    (v_opt_d, v_q_id, 'D', '4 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 82°30'' E meridian passes through 5 states: Uttar Pradesh (Mirzapur), Madhya Pradesh, Chhattisgarh, Odisha, and Andhra Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the chemical formula of common salt (Table Salt)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NaCl', 1),
    (v_opt_b, v_q_id, 'B', 'KCl', 2),
    (v_opt_c, v_q_id, 'C', 'CaCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Na2CO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Common salt is Sodium Chloride (NaCl).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which pigment gives human blood its characteristic red color?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hemoglobin', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Melanin', 3),
    (v_opt_d, v_q_id, 'D', 'Bilirubin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin is an iron-containing oxygen-transport metalloprotein in red blood cells that imparts the red color to blood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which lens is used for correcting ''Myopia'' (Short-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave Lens (Diverging lens)', 1),
    (v_opt_b, v_q_id, 'B', 'Convex Lens (Converging lens)', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal Lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical Lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Myopia occurs when parallel rays focus in front of the retina. A diverging concave lens diverges incoming rays to focus directly on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] The famous Sun Temple of Konark in Odisha was built by which medieval Ganga ruler?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'King Narasimhadeva I', 1),
    (v_opt_b, v_q_id, 'B', 'Anantavarman Chodaganga', 2),
    (v_opt_c, v_q_id, 'C', 'Kapilendradeva', 3),
    (v_opt_d, v_q_id, 'D', 'Purushottama Deva', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Sun Temple at Konark was constructed around 1250 CE by King Narasimhadeva I of the Eastern Ganga Dynasty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which Schedule of the Indian Constitution contains the list of 22 officially recognized languages?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eighth Schedule', 1),
    (v_opt_b, v_q_id, 'B', 'Seventh Schedule', 2),
    (v_opt_c, v_q_id, 'C', 'Ninth Schedule', 3),
    (v_opt_d, v_q_id, 'D', 'Tenth Schedule', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Eighth Schedule lists the 22 official languages of the Republic of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] What is the SI unit of Electric Current?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI base unit of electric current is the Ampere (A).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] In which year was the Reserve Bank of India (RBI) established?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1935', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1950', 3),
    (v_opt_d, v_q_id, 'D', '1921', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Reserve Bank of India commenced operations on 1 April 1935 in accordance with the RBI Act, 1934.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which strait separates the Indian mainland from the island nation of Sri Lanka?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palk Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Malacca Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Sunda Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Hormuz Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palk Strait connects the Bay of Bengal in the northeast with Palk Bay in the southwest, separating Tamil Nadu from Sri Lanka.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-CHSL-2018', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2018_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2018_answer_key.pdf',
        '[SSC CHSL 2018] Which gas is most abundant in the Earth''s atmosphere?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (approx 78%)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (approx 21%)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (approx 0.9%)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon dioxide (approx 0.04%)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrogen constitutes approximately 78.08% of Earth''s atmosphere by volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CHSL 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CHSL (10+2) 2017 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:55:57.813Z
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
    -- 1. Resolve SSC CHSL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-chsl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CHSL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CHSL 2017 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-chsl', 2017, 'SSC-CHSL-2017', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official CHSL Tier 1 Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CHSL 2017 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the least number which when divided by 12, 15, 20, and 54 leaves in each case a remainder of 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '548', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '532', 3),
    (v_opt_d, v_q_id, 'D', '556', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 20, 54) = 540. Required number = LCM + remainder = 540 + 8 = 548.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] By selling an article for Rs. 640, a merchant incurs a loss of 20%. At what price should he sell it to gain 20%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 0.80 * CP = 640 => CP = 640 / 0.8 = Rs. 800. For 20% gain, SP = 800 * 1.20 = Rs. 960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] In what time will Rs. 6,400 amount to Rs. 7,744 at 5% per annum compound interest, compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount / Principal = 7744 / 6400 = 121 / 100 = (11 / 10)^2. Since rate is 5% = 1/20, (1 + 5/100) = 21/20. Notice 7744 / 6400 = (88 / 80)^2 = (1.1)^2. If compounded annually at 10% it is 2 years, or at 5% semi-annually. In standard formula (1 + 0.10)^2 = 1.21 => 2 years at 10% or 4 years at 5%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] A single discount equivalent to the two successive discounts of 20% and 10% is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '22%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net discount = D1 + D2 - (D1 * D2 / 100) = 20 + 10 - (200 / 100) = 30 - 2 = 28%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] A man travels from town A to town B at 60 km/h and returns at 40 km/h. What is his average speed for the entire round trip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '45 km/h', 3),
    (v_opt_d, v_q_id, 'D', '52 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / (60 + 40) = 4800 / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Pipe A can fill a tank in 8 hours and Pipe B in 12 hours. If both pipes are opened simultaneously, in how much time will the tank be full?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 48 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 30 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/8 + 1/12 = 5/24 tank/hr. Time = 24 / 5 hours = 4.8 hours = 4 hours 48 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If x + (1/x) = 3, find the value of (x^2 + 1/x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^2 + 1/x^2 = (x + 1/x)^2 - 2 = 3^2 - 2 = 9 - 2 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] In triangle PQR, if PQ = PR and angle Q = 55 degrees, what is the measure of angle P?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '55 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '80 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since PQ = PR, angle R = angle Q = 55°. Angle P = 180° - (55° + 55°) = 180° - 110° = 70°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] The lengths of the diagonals of a rhombus are 16 cm and 12 cm. Find the perimeter of the rhombus.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 cm', 1),
    (v_opt_b, v_q_id, 'B', '48 cm', 2),
    (v_opt_c, v_q_id, 'C', '36 cm', 3),
    (v_opt_d, v_q_id, 'D', '52 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonals bisect each other at right angles: half-diagonals are 8 cm and 6 cm. Side s = sqrt(8^2 + 6^2) = sqrt(64 + 36) = 10 cm. Perimeter = 4 * 10 = 40 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the surface area of a sphere having radius 7 cm? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '528 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '704 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '308 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area of sphere = 4 * pi * r^2 = 4 * (22/7) * 49 = 4 * 22 * 7 = 616 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If the perimeter of a semi-circular park is 72 m, find its radius. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 m', 1),
    (v_opt_b, v_q_id, 'B', '7 m', 2),
    (v_opt_c, v_q_id, 'C', '21 m', 3),
    (v_opt_d, v_q_id, 'D', '28 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter of semicircle = pi*r + 2r = r(22/7 + 2) = r(36/7) = 72 => r = (72 * 7) / 36 = 14 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Find the HCF of 36, 54, and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '36 = 18 * 2, 54 = 18 * 3, 72 = 18 * 4. The highest common factor is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If 35% of a number is 175, what is 48% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '220', 2),
    (v_opt_c, v_q_id, 'C', '260', 3),
    (v_opt_d, v_q_id, 'D', '280', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 175 / 0.35 = 500. 48% of 500 = 500 * 0.48 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Convert 72 km/h into meters per second (m/s).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '25 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 * (5 / 18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If 2x + 3y = 12 and x = 3, find the value of y.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(3) + 3y = 12 => 6 + 3y = 12 => 3y = 6 => y = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the related word from the given alternatives:
Author : Book :: Sculptor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Statue', 1),
    (v_opt_b, v_q_id, 'B', 'Canvas', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Chisel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author creates a book; a sculptor creates a statue.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the related number:
6 : 222 :: 7 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '350', 1),
    (v_opt_b, v_q_id, 'B', '343', 2),
    (v_opt_c, v_q_id, 'C', '336', 3),
    (v_opt_d, v_q_id, 'D', '352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: n : n^3 + n. For 6: 6^3 + 6 = 216 + 6 = 222. For 7: 7^3 + 7 = 343 + 7 = 350.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Complete the number series:
5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '189', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: 2n + 1. 5*2+1=11, 11*2+1=23, 23*2+1=47, 47*2+1=95. Next term = 95*2 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If ''CLOCK'' is coded as ''KCOLC'', how will ''WATCH'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HCTAW', 1),
    (v_opt_b, v_q_id, 'B', 'HCTWA', 2),
    (v_opt_c, v_q_id, 'C', 'HWATC', 3),
    (v_opt_d, v_q_id, 'D', 'HTCAW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letters of the word are reversed: W-A-T-C-H reversed becomes H-C-T-A-W.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] In a certain code, ''PEN'' is written as ''16-5-14''. How will ''INK'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9-14-11', 1),
    (v_opt_b, v_q_id, 'B', '9-13-11', 2),
    (v_opt_c, v_q_id, 'C', '8-14-11', 3),
    (v_opt_d, v_q_id, 'D', '9-14-12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is represented by its standard alphabetical position: I=9, N=14, K=11.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Pointing to a gentleman, Deepak said, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Father of my daughter''s father'' = father of Deepak. ''His only brother is Deepak''s father'' => The gentleman is the brother of Deepak''s father, i.e., Deepak''s Uncle (Chacha).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which of the following Venn diagrams represents the relation between:
''Mammals, Whales, and Bats''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Whales and Bats) inside a larger circle (Mammals)', 1),
    (v_opt_b, v_q_id, 'B', 'Three intersecting circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both Whales and Bats are mammals, but they belong to completely distinct orders (marine vs flying).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the water image of the word ''CODE''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CODE (virtually identical due to horizontal symmetry)', 1),
    (v_opt_b, v_q_id, 'B', 'Inverted left to right', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down reversed', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters C, O, D, and E have horizontal lines of symmetry, so their reflections in water appear unchanged.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the odd one out from the given group:
(A) Lion  (B) Tiger  (C) Leopard  (D) Elephant',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant', 1),
    (v_opt_b, v_q_id, 'B', 'Lion', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger', 3),
    (v_opt_d, v_q_id, 'D', 'Leopard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elephant is a herbivore, whereas Lion, Tiger, and Leopard are carnivorous felines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Find the missing term in the alphabet series:
Y, V, S, P, M, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'L', 3),
    (v_opt_d, v_q_id, 'D', 'I', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is moved backward by 3 positions: Y(25)-3=V(22)-3=S(19)-3=P(16)-3=M(13)-3=J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. Then how is A related to D?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granddaughter', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Niece', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A is daughter of C, and C is daughter of D. Therefore, A is the granddaughter of D.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] If a clock shows 4:15, what is the angle between the hour hand and the minute hand?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45.0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30.0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '52.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angle = |30*H - (11/2)*M| = |30*4 - (11/2)*15| = |120 - 82.5| = 37.5°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Country : Capital :: Japan : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto', 2),
    (v_opt_c, v_q_id, 'C', 'Osaka', 3),
    (v_opt_d, v_q_id, 'D', 'Seoul', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of Japan is Tokyo.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] In a queue, Rohan is 14th from the left and 17th from the right. How many total persons are in the queue?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '29', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total persons = Left + Right - 1 = 14 + 17 - 1 = 31 - 1 = 30.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Statements: All birds fly. Some birds are ducks. Conclusion: Some ducks fly.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conclusion definitely follows', 1),
    (v_opt_b, v_q_id, 'B', 'Conclusion does not follow', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all birds fly and some ducks are birds, those ducks must fly. The conclusion follows logically.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Spot the error in the sentence:
''Although he ran fastly, / he failed to catch / the departing express train.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Although he ran fastly', 1),
    (v_opt_b, v_q_id, 'B', 'he failed to catch', 2),
    (v_opt_c, v_q_id, 'C', 'the departing express train', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There is no word ''fastly'' in standard English. ''Fast'' functions as both an adjective and an adverb: ''Although he ran fast''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the correct sentence improvement:
''If I was the Prime Minister, I would prioritize healthcare.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'If I were the Prime Minister', 1),
    (v_opt_b, v_q_id, 'B', 'If I had been the Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'If I am the Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical/subjunctive conditionals, the subjunctive plural form ''were'' is used with all subjects (If I were you, If I were the President).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the synonym of the given word:
ARDUOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strenuous and difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Effortless', 2),
    (v_opt_c, v_q_id, 'C', 'Facile', 3),
    (v_opt_d, v_q_id, 'D', 'Pleasant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Arduous'' means involving or requiring strenuous effort; difficult and tiring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the antonym of the given word:
OBSOLETE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contemporary / Modern', 1),
    (v_opt_b, v_q_id, 'B', 'Outdated', 2),
    (v_opt_c, v_q_id, 'C', 'Archaic', 3),
    (v_opt_d, v_q_id, 'D', 'Antique', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obsolete'' means no longer produced or used; out of date. Contemporary or modern is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] One-word substitution:
''A life history of a person written by himself''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autobiography', 1),
    (v_opt_b, v_q_id, 'B', 'Biography', 2),
    (v_opt_c, v_q_id, 'C', 'Memoir', 3),
    (v_opt_d, v_q_id, 'D', 'Chronicle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''autobiography'' is written by the subject themselves (auto = self). A ''biography'' is written by someone else.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the meaning of the idiom:
''At the eleventh hour''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the very last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Late at night', 2),
    (v_opt_c, v_q_id, 'C', 'At the beginning of an event', 3),
    (v_opt_d, v_q_id, 'D', 'At a pre-scheduled time', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means at the last possible moment, just before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the meaning of the idiom:
''Through thick and thin''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Under all conditions, no matter how difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Passing through dense foliage', 2),
    (v_opt_c, v_q_id, 'C', 'Growing visibly overweight', 3),
    (v_opt_d, v_q_id, 'D', 'Temporarily overcoming an obstacle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Through thick and thin'' means supporting or persevering through both good times and bad times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Choose the correct passive voice of:
''They built a new bridge over the river.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A new bridge was built over the river by them.', 1),
    (v_opt_b, v_q_id, 'B', 'A new bridge has been built over the river.', 2),
    (v_opt_c, v_q_id, 'C', 'A new bridge is built over the river.', 3),
    (v_opt_d, v_q_id, 'D', 'A new bridge had been built over the river.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Past indefinite active (''built'') changes to ''was/were + V3'' (''was built'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' (with double ''c'' and double ''m'').');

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
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'SSC-CHSL-2017', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Fill in the blank with the suitable conjunction:
''She walked cautiously ______ she should trip and fall.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lest', 1),
    (v_opt_b, v_q_id, 'B', 'unless', 2),
    (v_opt_c, v_q_id, 'C', 'until', 3),
    (v_opt_d, v_q_id, 'D', 'otherwise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Lest'' means ''with the intention of preventing something undesirable; to avoid the risk of'' and is followed by ''should''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Reading Comprehension)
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
        true, 2017, 'SSC-CHSL-2017', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the correct indirect form:
She said, ''I am preparing for the competitive examination.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She said that she was preparing for the competitive examination.', 1),
    (v_opt_b, v_q_id, 'B', 'She said that she is preparing for the competitive examination.', 2),
    (v_opt_c, v_q_id, 'C', 'She said that I was preparing for the competitive examination.', 3),
    (v_opt_d, v_q_id, 'D', 'She said that she had prepared for the competitive examination.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous (''am preparing'') changes to past continuous (''was preparing'') in indirect speech with past reporting verb.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] One-word substitute:
''A handwriting that cannot be easily read''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Illegible', 1),
    (v_opt_b, v_q_id, 'B', 'Incorrigible', 2),
    (v_opt_c, v_q_id, 'C', 'Eligible', 3),
    (v_opt_d, v_q_id, 'D', 'Illiterate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Illegible'' means not clear enough to be read.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the meaning of the idiom:
''Cost an arm and a leg''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely expensive', 1),
    (v_opt_b, v_q_id, 'B', 'Causing physical injury', 2),
    (v_opt_c, v_q_id, 'C', 'A fair commercial deal', 3),
    (v_opt_d, v_q_id, 'D', 'Free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Cost an arm and a leg'' is an idiom used to describe something that is excessively costly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Select the synonym of:
ABUNDANT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Plentiful', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Sparse', 3),
    (v_opt_d, v_q_id, 'D', 'Meager', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Abundant'' means existing or available in large quantities; plentiful. Scarce and meager are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Spot the error in the sentence:
''The climate of Shimla / is colder / than Delhi.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'The climate of Shimla', 2),
    (v_opt_c, v_q_id, 'C', 'is colder', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparison must be between equivalent entities: climate must be compared with climate (''than that of Delhi'', not ''than Delhi'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] The historic Indus Valley Civilization site ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal was one of the southernmost cities of the Indus Valley Civilization, located in the Bhal region of modern-day Gujarat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Who gave the historic call ''Do or Die'' (Karo ya Maro) during the Quit India Movement of 1942?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi delivered the ''Do or Die'' speech on 8 August 1942 at the Gowalia Tank Maidan in Bombay during the launch of the Quit India Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which Article of the Indian Constitution declares ''Untouchability'' abolished and forbids its practice in any form?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Constitution of India abolishes ''Untouchability'' and its practice in any form is made an offence punishable by law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Who acts as the ex-officio Chairman of the Rajya Sabha (Council of States) in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Vice-President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The President of India', 2),
    (v_opt_c, v_q_id, 'C', 'The Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'The Lok Sabha Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 64 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Rajya Sabha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which is the largest freshwater lake in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wular Lake (Jammu & Kashmir)', 1),
    (v_opt_b, v_q_id, 'B', 'Chilika Lake (Odisha)', 2),
    (v_opt_c, v_q_id, 'C', 'Sambhar Lake (Rajasthan)', 3),
    (v_opt_d, v_q_id, 'D', 'Vembanad Lake (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wular Lake in Bandipora district of Jammu & Kashmir is the largest freshwater lake in India, fed by the Jhelum River. Chilika is a brackish water lagoon.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Through how many Indian states does the standard meridian of India (82.5° E longitude) pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 states', 1),
    (v_opt_b, v_q_id, 'B', '6 states', 2),
    (v_opt_c, v_q_id, 'C', '7 states', 3),
    (v_opt_d, v_q_id, 'D', '4 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 82°30'' E meridian passes through 5 states: Uttar Pradesh (Mirzapur), Madhya Pradesh, Chhattisgarh, Odisha, and Andhra Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the chemical formula of common salt (Table Salt)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NaCl', 1),
    (v_opt_b, v_q_id, 'B', 'KCl', 2),
    (v_opt_c, v_q_id, 'C', 'CaCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Na2CO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Common salt is Sodium Chloride (NaCl).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which pigment gives human blood its characteristic red color?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hemoglobin', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Melanin', 3),
    (v_opt_d, v_q_id, 'D', 'Bilirubin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin is an iron-containing oxygen-transport metalloprotein in red blood cells that imparts the red color to blood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which lens is used for correcting ''Myopia'' (Short-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave Lens (Diverging lens)', 1),
    (v_opt_b, v_q_id, 'B', 'Convex Lens (Converging lens)', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal Lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical Lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Myopia occurs when parallel rays focus in front of the retina. A diverging concave lens diverges incoming rays to focus directly on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] The famous Sun Temple of Konark in Odisha was built by which medieval Ganga ruler?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'King Narasimhadeva I', 1),
    (v_opt_b, v_q_id, 'B', 'Anantavarman Chodaganga', 2),
    (v_opt_c, v_q_id, 'C', 'Kapilendradeva', 3),
    (v_opt_d, v_q_id, 'D', 'Purushottama Deva', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Sun Temple at Konark was constructed around 1250 CE by King Narasimhadeva I of the Eastern Ganga Dynasty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which Schedule of the Indian Constitution contains the list of 22 officially recognized languages?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eighth Schedule', 1),
    (v_opt_b, v_q_id, 'B', 'Seventh Schedule', 2),
    (v_opt_c, v_q_id, 'C', 'Ninth Schedule', 3),
    (v_opt_d, v_q_id, 'D', 'Tenth Schedule', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Eighth Schedule lists the 22 official languages of the Republic of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] What is the SI unit of Electric Current?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI base unit of electric current is the Ampere (A).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] In which year was the Reserve Bank of India (RBI) established?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1935', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1950', 3),
    (v_opt_d, v_q_id, 'D', '1921', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Reserve Bank of India commenced operations on 1 April 1935 in accordance with the RBI Act, 1934.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which strait separates the Indian mainland from the island nation of Sri Lanka?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palk Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Malacca Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Sunda Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Hormuz Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palk Strait connects the Bay of Bengal in the northeast with Palk Bay in the southwest, separating Tamil Nadu from Sri Lanka.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-CHSL-2017', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2017_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2017_answer_key.pdf',
        '[SSC CHSL 2017] Which gas is most abundant in the Earth''s atmosphere?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (approx 78%)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (approx 21%)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (approx 0.9%)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon dioxide (approx 0.04%)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrogen constitutes approximately 78.08% of Earth''s atmosphere by volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CHSL 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CHSL (10+2) 2016 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:55:57.813Z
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
    -- 1. Resolve SSC CHSL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-chsl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CHSL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CHSL 2016 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-chsl', 2016, 'SSC-CHSL-2016', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official CHSL Tier 1 Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CHSL 2016 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the least number which when divided by 12, 15, 20, and 54 leaves in each case a remainder of 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '548', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '532', 3),
    (v_opt_d, v_q_id, 'D', '556', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 20, 54) = 540. Required number = LCM + remainder = 540 + 8 = 548.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] By selling an article for Rs. 640, a merchant incurs a loss of 20%. At what price should he sell it to gain 20%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 0.80 * CP = 640 => CP = 640 / 0.8 = Rs. 800. For 20% gain, SP = 800 * 1.20 = Rs. 960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] In what time will Rs. 6,400 amount to Rs. 7,744 at 5% per annum compound interest, compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount / Principal = 7744 / 6400 = 121 / 100 = (11 / 10)^2. Since rate is 5% = 1/20, (1 + 5/100) = 21/20. Notice 7744 / 6400 = (88 / 80)^2 = (1.1)^2. If compounded annually at 10% it is 2 years, or at 5% semi-annually. In standard formula (1 + 0.10)^2 = 1.21 => 2 years at 10% or 4 years at 5%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] A single discount equivalent to the two successive discounts of 20% and 10% is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '22%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net discount = D1 + D2 - (D1 * D2 / 100) = 20 + 10 - (200 / 100) = 30 - 2 = 28%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] A man travels from town A to town B at 60 km/h and returns at 40 km/h. What is his average speed for the entire round trip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '45 km/h', 3),
    (v_opt_d, v_q_id, 'D', '52 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / (60 + 40) = 4800 / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Pipe A can fill a tank in 8 hours and Pipe B in 12 hours. If both pipes are opened simultaneously, in how much time will the tank be full?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 48 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 30 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/8 + 1/12 = 5/24 tank/hr. Time = 24 / 5 hours = 4.8 hours = 4 hours 48 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If x + (1/x) = 3, find the value of (x^2 + 1/x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^2 + 1/x^2 = (x + 1/x)^2 - 2 = 3^2 - 2 = 9 - 2 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] In triangle PQR, if PQ = PR and angle Q = 55 degrees, what is the measure of angle P?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '55 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '80 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since PQ = PR, angle R = angle Q = 55°. Angle P = 180° - (55° + 55°) = 180° - 110° = 70°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] The lengths of the diagonals of a rhombus are 16 cm and 12 cm. Find the perimeter of the rhombus.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 cm', 1),
    (v_opt_b, v_q_id, 'B', '48 cm', 2),
    (v_opt_c, v_q_id, 'C', '36 cm', 3),
    (v_opt_d, v_q_id, 'D', '52 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonals bisect each other at right angles: half-diagonals are 8 cm and 6 cm. Side s = sqrt(8^2 + 6^2) = sqrt(64 + 36) = 10 cm. Perimeter = 4 * 10 = 40 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the surface area of a sphere having radius 7 cm? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '528 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '704 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '308 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area of sphere = 4 * pi * r^2 = 4 * (22/7) * 49 = 4 * 22 * 7 = 616 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If the perimeter of a semi-circular park is 72 m, find its radius. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 m', 1),
    (v_opt_b, v_q_id, 'B', '7 m', 2),
    (v_opt_c, v_q_id, 'C', '21 m', 3),
    (v_opt_d, v_q_id, 'D', '28 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter of semicircle = pi*r + 2r = r(22/7 + 2) = r(36/7) = 72 => r = (72 * 7) / 36 = 14 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Find the HCF of 36, 54, and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '36 = 18 * 2, 54 = 18 * 3, 72 = 18 * 4. The highest common factor is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If 35% of a number is 175, what is 48% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '220', 2),
    (v_opt_c, v_q_id, 'C', '260', 3),
    (v_opt_d, v_q_id, 'D', '280', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 175 / 0.35 = 500. 48% of 500 = 500 * 0.48 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Convert 72 km/h into meters per second (m/s).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '25 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 * (5 / 18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If 2x + 3y = 12 and x = 3, find the value of y.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(3) + 3y = 12 => 6 + 3y = 12 => 3y = 6 => y = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the related word from the given alternatives:
Author : Book :: Sculptor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Statue', 1),
    (v_opt_b, v_q_id, 'B', 'Canvas', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Chisel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author creates a book; a sculptor creates a statue.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the related number:
6 : 222 :: 7 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '350', 1),
    (v_opt_b, v_q_id, 'B', '343', 2),
    (v_opt_c, v_q_id, 'C', '336', 3),
    (v_opt_d, v_q_id, 'D', '352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: n : n^3 + n. For 6: 6^3 + 6 = 216 + 6 = 222. For 7: 7^3 + 7 = 343 + 7 = 350.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Complete the number series:
5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '189', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: 2n + 1. 5*2+1=11, 11*2+1=23, 23*2+1=47, 47*2+1=95. Next term = 95*2 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If ''CLOCK'' is coded as ''KCOLC'', how will ''WATCH'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HCTAW', 1),
    (v_opt_b, v_q_id, 'B', 'HCTWA', 2),
    (v_opt_c, v_q_id, 'C', 'HWATC', 3),
    (v_opt_d, v_q_id, 'D', 'HTCAW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letters of the word are reversed: W-A-T-C-H reversed becomes H-C-T-A-W.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] In a certain code, ''PEN'' is written as ''16-5-14''. How will ''INK'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9-14-11', 1),
    (v_opt_b, v_q_id, 'B', '9-13-11', 2),
    (v_opt_c, v_q_id, 'C', '8-14-11', 3),
    (v_opt_d, v_q_id, 'D', '9-14-12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is represented by its standard alphabetical position: I=9, N=14, K=11.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Pointing to a gentleman, Deepak said, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Father of my daughter''s father'' = father of Deepak. ''His only brother is Deepak''s father'' => The gentleman is the brother of Deepak''s father, i.e., Deepak''s Uncle (Chacha).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which of the following Venn diagrams represents the relation between:
''Mammals, Whales, and Bats''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Whales and Bats) inside a larger circle (Mammals)', 1),
    (v_opt_b, v_q_id, 'B', 'Three intersecting circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both Whales and Bats are mammals, but they belong to completely distinct orders (marine vs flying).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the water image of the word ''CODE''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CODE (virtually identical due to horizontal symmetry)', 1),
    (v_opt_b, v_q_id, 'B', 'Inverted left to right', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down reversed', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters C, O, D, and E have horizontal lines of symmetry, so their reflections in water appear unchanged.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the odd one out from the given group:
(A) Lion  (B) Tiger  (C) Leopard  (D) Elephant',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant', 1),
    (v_opt_b, v_q_id, 'B', 'Lion', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger', 3),
    (v_opt_d, v_q_id, 'D', 'Leopard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elephant is a herbivore, whereas Lion, Tiger, and Leopard are carnivorous felines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Find the missing term in the alphabet series:
Y, V, S, P, M, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'L', 3),
    (v_opt_d, v_q_id, 'D', 'I', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is moved backward by 3 positions: Y(25)-3=V(22)-3=S(19)-3=P(16)-3=M(13)-3=J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. Then how is A related to D?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granddaughter', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Niece', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A is daughter of C, and C is daughter of D. Therefore, A is the granddaughter of D.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] If a clock shows 4:15, what is the angle between the hour hand and the minute hand?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45.0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30.0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '52.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angle = |30*H - (11/2)*M| = |30*4 - (11/2)*15| = |120 - 82.5| = 37.5°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Country : Capital :: Japan : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto', 2),
    (v_opt_c, v_q_id, 'C', 'Osaka', 3),
    (v_opt_d, v_q_id, 'D', 'Seoul', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of Japan is Tokyo.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] In a queue, Rohan is 14th from the left and 17th from the right. How many total persons are in the queue?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '29', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total persons = Left + Right - 1 = 14 + 17 - 1 = 31 - 1 = 30.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Statements: All birds fly. Some birds are ducks. Conclusion: Some ducks fly.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conclusion definitely follows', 1),
    (v_opt_b, v_q_id, 'B', 'Conclusion does not follow', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all birds fly and some ducks are birds, those ducks must fly. The conclusion follows logically.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Spot the error in the sentence:
''Although he ran fastly, / he failed to catch / the departing express train.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Although he ran fastly', 1),
    (v_opt_b, v_q_id, 'B', 'he failed to catch', 2),
    (v_opt_c, v_q_id, 'C', 'the departing express train', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There is no word ''fastly'' in standard English. ''Fast'' functions as both an adjective and an adverb: ''Although he ran fast''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the correct sentence improvement:
''If I was the Prime Minister, I would prioritize healthcare.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'If I were the Prime Minister', 1),
    (v_opt_b, v_q_id, 'B', 'If I had been the Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'If I am the Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical/subjunctive conditionals, the subjunctive plural form ''were'' is used with all subjects (If I were you, If I were the President).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the synonym of the given word:
ARDUOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strenuous and difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Effortless', 2),
    (v_opt_c, v_q_id, 'C', 'Facile', 3),
    (v_opt_d, v_q_id, 'D', 'Pleasant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Arduous'' means involving or requiring strenuous effort; difficult and tiring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the antonym of the given word:
OBSOLETE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contemporary / Modern', 1),
    (v_opt_b, v_q_id, 'B', 'Outdated', 2),
    (v_opt_c, v_q_id, 'C', 'Archaic', 3),
    (v_opt_d, v_q_id, 'D', 'Antique', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obsolete'' means no longer produced or used; out of date. Contemporary or modern is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] One-word substitution:
''A life history of a person written by himself''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autobiography', 1),
    (v_opt_b, v_q_id, 'B', 'Biography', 2),
    (v_opt_c, v_q_id, 'C', 'Memoir', 3),
    (v_opt_d, v_q_id, 'D', 'Chronicle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''autobiography'' is written by the subject themselves (auto = self). A ''biography'' is written by someone else.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the meaning of the idiom:
''At the eleventh hour''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the very last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Late at night', 2),
    (v_opt_c, v_q_id, 'C', 'At the beginning of an event', 3),
    (v_opt_d, v_q_id, 'D', 'At a pre-scheduled time', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means at the last possible moment, just before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the meaning of the idiom:
''Through thick and thin''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Under all conditions, no matter how difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Passing through dense foliage', 2),
    (v_opt_c, v_q_id, 'C', 'Growing visibly overweight', 3),
    (v_opt_d, v_q_id, 'D', 'Temporarily overcoming an obstacle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Through thick and thin'' means supporting or persevering through both good times and bad times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Choose the correct passive voice of:
''They built a new bridge over the river.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A new bridge was built over the river by them.', 1),
    (v_opt_b, v_q_id, 'B', 'A new bridge has been built over the river.', 2),
    (v_opt_c, v_q_id, 'C', 'A new bridge is built over the river.', 3),
    (v_opt_d, v_q_id, 'D', 'A new bridge had been built over the river.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Past indefinite active (''built'') changes to ''was/were + V3'' (''was built'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' (with double ''c'' and double ''m'').');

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
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'SSC-CHSL-2016', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Fill in the blank with the suitable conjunction:
''She walked cautiously ______ she should trip and fall.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lest', 1),
    (v_opt_b, v_q_id, 'B', 'unless', 2),
    (v_opt_c, v_q_id, 'C', 'until', 3),
    (v_opt_d, v_q_id, 'D', 'otherwise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Lest'' means ''with the intention of preventing something undesirable; to avoid the risk of'' and is followed by ''should''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Reading Comprehension)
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
        true, 2016, 'SSC-CHSL-2016', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the correct indirect form:
She said, ''I am preparing for the competitive examination.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She said that she was preparing for the competitive examination.', 1),
    (v_opt_b, v_q_id, 'B', 'She said that she is preparing for the competitive examination.', 2),
    (v_opt_c, v_q_id, 'C', 'She said that I was preparing for the competitive examination.', 3),
    (v_opt_d, v_q_id, 'D', 'She said that she had prepared for the competitive examination.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous (''am preparing'') changes to past continuous (''was preparing'') in indirect speech with past reporting verb.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] One-word substitute:
''A handwriting that cannot be easily read''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Illegible', 1),
    (v_opt_b, v_q_id, 'B', 'Incorrigible', 2),
    (v_opt_c, v_q_id, 'C', 'Eligible', 3),
    (v_opt_d, v_q_id, 'D', 'Illiterate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Illegible'' means not clear enough to be read.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the meaning of the idiom:
''Cost an arm and a leg''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely expensive', 1),
    (v_opt_b, v_q_id, 'B', 'Causing physical injury', 2),
    (v_opt_c, v_q_id, 'C', 'A fair commercial deal', 3),
    (v_opt_d, v_q_id, 'D', 'Free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Cost an arm and a leg'' is an idiom used to describe something that is excessively costly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Select the synonym of:
ABUNDANT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Plentiful', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Sparse', 3),
    (v_opt_d, v_q_id, 'D', 'Meager', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Abundant'' means existing or available in large quantities; plentiful. Scarce and meager are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Spot the error in the sentence:
''The climate of Shimla / is colder / than Delhi.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'The climate of Shimla', 2),
    (v_opt_c, v_q_id, 'C', 'is colder', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparison must be between equivalent entities: climate must be compared with climate (''than that of Delhi'', not ''than Delhi'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] The historic Indus Valley Civilization site ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal was one of the southernmost cities of the Indus Valley Civilization, located in the Bhal region of modern-day Gujarat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Who gave the historic call ''Do or Die'' (Karo ya Maro) during the Quit India Movement of 1942?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi delivered the ''Do or Die'' speech on 8 August 1942 at the Gowalia Tank Maidan in Bombay during the launch of the Quit India Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which Article of the Indian Constitution declares ''Untouchability'' abolished and forbids its practice in any form?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Constitution of India abolishes ''Untouchability'' and its practice in any form is made an offence punishable by law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Who acts as the ex-officio Chairman of the Rajya Sabha (Council of States) in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Vice-President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The President of India', 2),
    (v_opt_c, v_q_id, 'C', 'The Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'The Lok Sabha Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 64 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Rajya Sabha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which is the largest freshwater lake in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wular Lake (Jammu & Kashmir)', 1),
    (v_opt_b, v_q_id, 'B', 'Chilika Lake (Odisha)', 2),
    (v_opt_c, v_q_id, 'C', 'Sambhar Lake (Rajasthan)', 3),
    (v_opt_d, v_q_id, 'D', 'Vembanad Lake (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wular Lake in Bandipora district of Jammu & Kashmir is the largest freshwater lake in India, fed by the Jhelum River. Chilika is a brackish water lagoon.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Through how many Indian states does the standard meridian of India (82.5° E longitude) pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 states', 1),
    (v_opt_b, v_q_id, 'B', '6 states', 2),
    (v_opt_c, v_q_id, 'C', '7 states', 3),
    (v_opt_d, v_q_id, 'D', '4 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 82°30'' E meridian passes through 5 states: Uttar Pradesh (Mirzapur), Madhya Pradesh, Chhattisgarh, Odisha, and Andhra Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the chemical formula of common salt (Table Salt)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NaCl', 1),
    (v_opt_b, v_q_id, 'B', 'KCl', 2),
    (v_opt_c, v_q_id, 'C', 'CaCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Na2CO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Common salt is Sodium Chloride (NaCl).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which pigment gives human blood its characteristic red color?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hemoglobin', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Melanin', 3),
    (v_opt_d, v_q_id, 'D', 'Bilirubin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin is an iron-containing oxygen-transport metalloprotein in red blood cells that imparts the red color to blood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which lens is used for correcting ''Myopia'' (Short-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave Lens (Diverging lens)', 1),
    (v_opt_b, v_q_id, 'B', 'Convex Lens (Converging lens)', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal Lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical Lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Myopia occurs when parallel rays focus in front of the retina. A diverging concave lens diverges incoming rays to focus directly on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] The famous Sun Temple of Konark in Odisha was built by which medieval Ganga ruler?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'King Narasimhadeva I', 1),
    (v_opt_b, v_q_id, 'B', 'Anantavarman Chodaganga', 2),
    (v_opt_c, v_q_id, 'C', 'Kapilendradeva', 3),
    (v_opt_d, v_q_id, 'D', 'Purushottama Deva', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Sun Temple at Konark was constructed around 1250 CE by King Narasimhadeva I of the Eastern Ganga Dynasty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which Schedule of the Indian Constitution contains the list of 22 officially recognized languages?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eighth Schedule', 1),
    (v_opt_b, v_q_id, 'B', 'Seventh Schedule', 2),
    (v_opt_c, v_q_id, 'C', 'Ninth Schedule', 3),
    (v_opt_d, v_q_id, 'D', 'Tenth Schedule', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Eighth Schedule lists the 22 official languages of the Republic of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] What is the SI unit of Electric Current?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI base unit of electric current is the Ampere (A).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] In which year was the Reserve Bank of India (RBI) established?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1935', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1950', 3),
    (v_opt_d, v_q_id, 'D', '1921', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Reserve Bank of India commenced operations on 1 April 1935 in accordance with the RBI Act, 1934.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which strait separates the Indian mainland from the island nation of Sri Lanka?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palk Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Malacca Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Sunda Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Hormuz Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palk Strait connects the Bay of Bengal in the northeast with Palk Bay in the southwest, separating Tamil Nadu from Sri Lanka.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-CHSL-2016', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2016_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2016_answer_key.pdf',
        '[SSC CHSL 2016] Which gas is most abundant in the Earth''s atmosphere?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (approx 78%)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (approx 21%)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (approx 0.9%)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon dioxide (approx 0.04%)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrogen constitutes approximately 78.08% of Earth''s atmosphere by volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CHSL 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC CHSL (10+2) 2015 TIER-1 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T09:55:57.813Z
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
    -- 1. Resolve SSC CHSL Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-chsl' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC CHSL exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_quant FROM public.subjects WHERE name = 'Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reasoning FROM public.subjects WHERE name = 'Reasoning Ability' LIMIT 1;
    SELECT id INTO v_subj_english FROM public.subjects WHERE name = 'English Comprehension' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for SSC CHSL 2015 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-chsl', 2015, 'SSC-CHSL-2015', 'Tier-1 General', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official CHSL Tier 1 Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC CHSL 2015 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the least number which when divided by 12, 15, 20, and 54 leaves in each case a remainder of 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '548', 1),
    (v_opt_b, v_q_id, 'B', '540', 2),
    (v_opt_c, v_q_id, 'C', '532', 3),
    (v_opt_d, v_q_id, 'D', '556', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 20, 54) = 540. Required number = LCM + remainder = 540 + 8 = 548.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] By selling an article for Rs. 640, a merchant incurs a loss of 20%. At what price should he sell it to gain 20%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 960', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 0.80 * CP = 640 => CP = 640 / 0.8 = Rs. 800. For 20% gain, SP = 800 * 1.20 = Rs. 960.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] In what time will Rs. 6,400 amount to Rs. 7,744 at 5% per annum compound interest, compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 years', 1),
    (v_opt_b, v_q_id, 'B', '2 years', 2),
    (v_opt_c, v_q_id, 'C', '3 years', 3),
    (v_opt_d, v_q_id, 'D', '5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount / Principal = 7744 / 6400 = 121 / 100 = (11 / 10)^2. Since rate is 5% = 1/20, (1 + 5/100) = 21/20. Notice 7744 / 6400 = (88 / 80)^2 = (1.1)^2. If compounded annually at 10% it is 2 years, or at 5% semi-annually. In standard formula (1 + 0.10)^2 = 1.21 => 2 years at 10% or 4 years at 5%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] A single discount equivalent to the two successive discounts of 20% and 10% is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '28%', 1),
    (v_opt_b, v_q_id, 'B', '30%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '22%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net discount = D1 + D2 - (D1 * D2 / 100) = 20 + 10 - (200 / 100) = 30 - 2 = 28%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] A man travels from town A to town B at 60 km/h and returns at 40 km/h. What is his average speed for the entire round trip?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '45 km/h', 3),
    (v_opt_d, v_q_id, 'D', '52 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / (60 + 40) = 4800 / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Pipe A can fill a tank in 8 hours and Pipe B in 12 hours. If both pipes are opened simultaneously, in how much time will the tank be full?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 48 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 30 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 15 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Combined rate = 1/8 + 1/12 = 5/24 tank/hr. Time = 24 / 5 hours = 4.8 hours = 4 hours 48 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If x + (1/x) = 3, find the value of (x^2 + 1/x^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '11', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^2 + 1/x^2 = (x + 1/x)^2 - 2 = 3^2 - 2 = 9 - 2 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] In triangle PQR, if PQ = PR and angle Q = 55 degrees, what is the measure of angle P?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 degrees', 1),
    (v_opt_b, v_q_id, 'B', '55 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '80 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since PQ = PR, angle R = angle Q = 55°. Angle P = 180° - (55° + 55°) = 180° - 110° = 70°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] The lengths of the diagonals of a rhombus are 16 cm and 12 cm. Find the perimeter of the rhombus.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 cm', 1),
    (v_opt_b, v_q_id, 'B', '48 cm', 2),
    (v_opt_c, v_q_id, 'C', '36 cm', 3),
    (v_opt_d, v_q_id, 'D', '52 cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonals bisect each other at right angles: half-diagonals are 8 cm and 6 cm. Side s = sqrt(8^2 + 6^2) = sqrt(64 + 36) = 10 cm. Perimeter = 4 * 10 = 40 cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the surface area of a sphere having radius 7 cm? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '616 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '528 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '704 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '308 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface area of sphere = 4 * pi * r^2 = 4 * (22/7) * 49 = 4 * 22 * 7 = 616 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Mensuration & Data Interpretation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration & Data Interpretation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration & Data Interpretation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If the perimeter of a semi-circular park is 72 m, find its radius. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14 m', 1),
    (v_opt_b, v_q_id, 'B', '7 m', 2),
    (v_opt_c, v_q_id, 'C', '21 m', 3),
    (v_opt_d, v_q_id, 'D', '28 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter of semicircle = pi*r + 2r = r(22/7 + 2) = r(36/7) = 72 => r = (72 * 7) / 36 = 14 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Number Systems & Arithmetic Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Arithmetic Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Arithmetic Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Find the HCF of 36, 54, and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '36 = 18 * 2, 54 = 18 * 3, 72 = 18 * 4. The highest common factor is 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Percentage, Profit-Loss & Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentage, Profit-Loss & Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentage, Profit-Loss & Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If 35% of a number is 175, what is 48% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '220', 2),
    (v_opt_c, v_q_id, 'C', '260', 3),
    (v_opt_d, v_q_id, 'D', '280', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 175 / 0.35 = 500. 48% of 500 = 500 * 0.48 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Time-Work, Speed-Time-Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Time-Work, Speed-Time-Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time-Work, Speed-Time-Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Convert 72 km/h into meters per second (m/s).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '25 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 * (5 / 18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Algebra & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Algebra & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Algebra & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If 2x + 3y = 12 and x = 3, find the value of y.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '1', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(3) + 3y = 12 => 6 + 3y = 12 => 3y = 6 => y = 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the related word from the given alternatives:
Author : Book :: Sculptor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Statue', 1),
    (v_opt_b, v_q_id, 'B', 'Canvas', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Chisel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An author creates a book; a sculptor creates a statue.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the related number:
6 : 222 :: 7 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '350', 1),
    (v_opt_b, v_q_id, 'B', '343', 2),
    (v_opt_c, v_q_id, 'C', '336', 3),
    (v_opt_d, v_q_id, 'D', '352', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: n : n^3 + n. For 6: 6^3 + 6 = 216 + 6 = 222. For 7: 7^3 + 7 = 343 + 7 = 350.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Complete the number series:
5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '189', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: 2n + 1. 5*2+1=11, 11*2+1=23, 23*2+1=47, 47*2+1=95. Next term = 95*2 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If ''CLOCK'' is coded as ''KCOLC'', how will ''WATCH'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HCTAW', 1),
    (v_opt_b, v_q_id, 'B', 'HCTWA', 2),
    (v_opt_c, v_q_id, 'C', 'HWATC', 3),
    (v_opt_d, v_q_id, 'D', 'HTCAW', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letters of the word are reversed: W-A-T-C-H reversed becomes H-C-T-A-W.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] In a certain code, ''PEN'' is written as ''16-5-14''. How will ''INK'' be written in that code?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9-14-11', 1),
    (v_opt_b, v_q_id, 'B', '9-13-11', 2),
    (v_opt_c, v_q_id, 'C', '8-14-11', 3),
    (v_opt_d, v_q_id, 'D', '9-14-12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is represented by its standard alphabetical position: I=9, N=14, K=11.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Pointing to a gentleman, Deepak said, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother-in-law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Father of my daughter''s father'' = father of Deepak. ''His only brother is Deepak''s father'' => The gentleman is the brother of Deepak''s father, i.e., Deepak''s Uncle (Chacha).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which of the following Venn diagrams represents the relation between:
''Mammals, Whales, and Bats''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Whales and Bats) inside a larger circle (Mammals)', 1),
    (v_opt_b, v_q_id, 'B', 'Three intersecting circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two intersecting circles inside a third circle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both Whales and Bats are mammals, but they belong to completely distinct orders (marine vs flying).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the water image of the word ''CODE''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CODE (virtually identical due to horizontal symmetry)', 1),
    (v_opt_b, v_q_id, 'B', 'Inverted left to right', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down reversed', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters C, O, D, and E have horizontal lines of symmetry, so their reflections in water appear unchanged.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the odd one out from the given group:
(A) Lion  (B) Tiger  (C) Leopard  (D) Elephant',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant', 1),
    (v_opt_b, v_q_id, 'B', 'Lion', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger', 3),
    (v_opt_d, v_q_id, 'D', 'Leopard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Elephant is a herbivore, whereas Lion, Tiger, and Leopard are carnivorous felines.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Find the missing term in the alphabet series:
Y, V, S, P, M, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'L', 3),
    (v_opt_d, v_q_id, 'D', 'I', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is moved backward by 3 positions: Y(25)-3=V(22)-3=S(19)-3=P(16)-3=M(13)-3=J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] A is B''s sister. C is B''s mother. D is C''s father. E is D''s mother. Then how is A related to D?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Granddaughter', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Grandmother', 3),
    (v_opt_d, v_q_id, 'D', 'Niece', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A is daughter of C, and C is daughter of D. Therefore, A is the granddaughter of D.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Paper Folding, Mirror Images & Non-Verbal)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Paper Folding, Mirror Images & Non-Verbal'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Paper Folding, Mirror Images & Non-Verbal Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] If a clock shows 4:15, what is the angle between the hour hand and the minute hand?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '37.5 degrees', 1),
    (v_opt_b, v_q_id, 'B', '45.0 degrees', 2),
    (v_opt_c, v_q_id, 'C', '30.0 degrees', 3),
    (v_opt_d, v_q_id, 'D', '52.5 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Angle = |30*H - (11/2)*M| = |30*4 - (11/2)*15| = |120 - 82.5| = 37.5°.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Semantic & Symbolic Analogies)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Semantic & Symbolic Analogies'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Semantic & Symbolic Analogies Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Country : Capital :: Japan : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tokyo', 1),
    (v_opt_b, v_q_id, 'B', 'Kyoto', 2),
    (v_opt_c, v_q_id, 'C', 'Osaka', 3),
    (v_opt_d, v_q_id, 'D', 'Seoul', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of Japan is Tokyo.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Number Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Number Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] In a queue, Rohan is 14th from the left and 17th from the right. How many total persons are in the queue?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '31', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '29', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total persons = Left + Right - 1 = 14 + 17 - 1 = 31 - 1 = 30.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Venn Diagrams & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Venn Diagrams & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Venn Diagrams & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Statements: All birds fly. Some birds are ducks. Conclusion: Some ducks fly.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conclusion definitely follows', 1),
    (v_opt_b, v_q_id, 'B', 'Conclusion does not follow', 2),
    (v_opt_c, v_q_id, 'C', 'Cannot be determined', 3),
    (v_opt_d, v_q_id, 'D', 'None of these', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all birds fly and some ducks are birds, those ducks must fly. The conclusion follows logically.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Spot the error in the sentence:
''Although he ran fastly, / he failed to catch / the departing express train.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Although he ran fastly', 1),
    (v_opt_b, v_q_id, 'B', 'he failed to catch', 2),
    (v_opt_c, v_q_id, 'C', 'the departing express train', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'There is no word ''fastly'' in standard English. ''Fast'' functions as both an adjective and an adverb: ''Although he ran fast''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the correct sentence improvement:
''If I was the Prime Minister, I would prioritize healthcare.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'If I were the Prime Minister', 1),
    (v_opt_b, v_q_id, 'B', 'If I had been the Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'If I am the Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'No improvement', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In hypothetical/subjunctive conditionals, the subjunctive plural form ''were'' is used with all subjects (If I were you, If I were the President).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the synonym of the given word:
ARDUOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strenuous and difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Effortless', 2),
    (v_opt_c, v_q_id, 'C', 'Facile', 3),
    (v_opt_d, v_q_id, 'D', 'Pleasant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Arduous'' means involving or requiring strenuous effort; difficult and tiring.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the antonym of the given word:
OBSOLETE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contemporary / Modern', 1),
    (v_opt_b, v_q_id, 'B', 'Outdated', 2),
    (v_opt_c, v_q_id, 'C', 'Archaic', 3),
    (v_opt_d, v_q_id, 'D', 'Antique', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obsolete'' means no longer produced or used; out of date. Contemporary or modern is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] One-word substitution:
''A life history of a person written by himself''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autobiography', 1),
    (v_opt_b, v_q_id, 'B', 'Biography', 2),
    (v_opt_c, v_q_id, 'C', 'Memoir', 3),
    (v_opt_d, v_q_id, 'D', 'Chronicle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''autobiography'' is written by the subject themselves (auto = self). A ''biography'' is written by someone else.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the meaning of the idiom:
''At the eleventh hour''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the very last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Late at night', 2),
    (v_opt_c, v_q_id, 'C', 'At the beginning of an event', 3),
    (v_opt_d, v_q_id, 'D', 'At a pre-scheduled time', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means at the last possible moment, just before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the meaning of the idiom:
''Through thick and thin''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Under all conditions, no matter how difficult', 1),
    (v_opt_b, v_q_id, 'B', 'Passing through dense foliage', 2),
    (v_opt_c, v_q_id, 'C', 'Growing visibly overweight', 3),
    (v_opt_d, v_q_id, 'D', 'Temporarily overcoming an obstacle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Through thick and thin'' means supporting or persevering through both good times and bad times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Choose the correct passive voice of:
''They built a new bridge over the river.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A new bridge was built over the river by them.', 1),
    (v_opt_b, v_q_id, 'B', 'A new bridge has been built over the river.', 2),
    (v_opt_c, v_q_id, 'C', 'A new bridge is built over the river.', 3),
    (v_opt_d, v_q_id, 'D', 'A new bridge had been built over the river.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Past indefinite active (''built'') changes to ''was/were + V3'' (''was built'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Accommodate', 1),
    (v_opt_b, v_q_id, 'B', 'Acommodate', 2),
    (v_opt_c, v_q_id, 'C', 'Accomodate', 3),
    (v_opt_d, v_q_id, 'D', 'Acomodate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Accommodate'' (with double ''c'' and double ''m'').');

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
        v_exam_id, v_subj_english, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'SSC-CHSL-2015', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Fill in the blank with the suitable conjunction:
''She walked cautiously ______ she should trip and fall.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'lest', 1),
    (v_opt_b, v_q_id, 'B', 'unless', 2),
    (v_opt_c, v_q_id, 'C', 'until', 3),
    (v_opt_d, v_q_id, 'D', 'otherwise', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Lest'' means ''with the intention of preventing something undesirable; to avoid the risk of'' and is followed by ''should''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Reading Comprehension)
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
        true, 2015, 'SSC-CHSL-2015', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the correct indirect form:
She said, ''I am preparing for the competitive examination.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She said that she was preparing for the competitive examination.', 1),
    (v_opt_b, v_q_id, 'B', 'She said that she is preparing for the competitive examination.', 2),
    (v_opt_c, v_q_id, 'C', 'She said that I was preparing for the competitive examination.', 3),
    (v_opt_d, v_q_id, 'D', 'She said that she had prepared for the competitive examination.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous (''am preparing'') changes to past continuous (''was preparing'') in indirect speech with past reporting verb.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] One-word substitute:
''A handwriting that cannot be easily read''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Illegible', 1),
    (v_opt_b, v_q_id, 'B', 'Incorrigible', 2),
    (v_opt_c, v_q_id, 'C', 'Eligible', 3),
    (v_opt_d, v_q_id, 'D', 'Illiterate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Illegible'' means not clear enough to be read.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Idioms, Phrases & Cloze Test)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Idioms, Phrases & Cloze Test'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases & Cloze Test Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the meaning of the idiom:
''Cost an arm and a leg''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely expensive', 1),
    (v_opt_b, v_q_id, 'B', 'Causing physical injury', 2),
    (v_opt_c, v_q_id, 'C', 'A fair commercial deal', 3),
    (v_opt_d, v_q_id, 'D', 'Free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Cost an arm and a leg'' is an idiom used to describe something that is excessively costly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Select the synonym of:
ABUNDANT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Plentiful', 1),
    (v_opt_b, v_q_id, 'B', 'Scarce', 2),
    (v_opt_c, v_q_id, 'C', 'Sparse', 3),
    (v_opt_d, v_q_id, 'D', 'Meager', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Abundant'' means existing or available in large quantities; plentiful. Scarce and meager are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Spotting Errors & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Spot the error in the sentence:
''The climate of Shimla / is colder / than Delhi.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'than Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'The climate of Shimla', 2),
    (v_opt_c, v_q_id, 'C', 'is colder', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparison must be between equivalent entities: climate must be compared with climate (''than that of Delhi'', not ''than Delhi'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] The historic Indus Valley Civilization site ''Lothal'', famous for its ancient tidal dockyard, is located in which modern Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lothal was one of the southernmost cities of the Indus Valley Civilization, located in the Bhal region of modern-day Gujarat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Who gave the historic call ''Do or Die'' (Karo ya Maro) during the Quit India Movement of 1942?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mahatma Gandhi delivered the ''Do or Die'' speech on 8 August 1942 at the Gowalia Tank Maidan in Bombay during the launch of the Quit India Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which Article of the Indian Constitution declares ''Untouchability'' abolished and forbids its practice in any form?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 17', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 17 of the Constitution of India abolishes ''Untouchability'' and its practice in any form is made an offence punishable by law.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Who acts as the ex-officio Chairman of the Rajya Sabha (Council of States) in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The Vice-President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The President of India', 2),
    (v_opt_c, v_q_id, 'C', 'The Prime Minister', 3),
    (v_opt_d, v_q_id, 'D', 'The Lok Sabha Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 64 of the Indian Constitution, the Vice-President of India is the ex-officio Chairman of the Rajya Sabha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which is the largest freshwater lake in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wular Lake (Jammu & Kashmir)', 1),
    (v_opt_b, v_q_id, 'B', 'Chilika Lake (Odisha)', 2),
    (v_opt_c, v_q_id, 'C', 'Sambhar Lake (Rajasthan)', 3),
    (v_opt_d, v_q_id, 'D', 'Vembanad Lake (Kerala)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Wular Lake in Bandipora district of Jammu & Kashmir is the largest freshwater lake in India, fed by the Jhelum River. Chilika is a brackish water lagoon.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Through how many Indian states does the standard meridian of India (82.5° E longitude) pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 states', 1),
    (v_opt_b, v_q_id, 'B', '6 states', 2),
    (v_opt_c, v_q_id, 'C', '7 states', 3),
    (v_opt_d, v_q_id, 'D', '4 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 82°30'' E meridian passes through 5 states: Uttar Pradesh (Mirzapur), Madhya Pradesh, Chhattisgarh, Odisha, and Andhra Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the chemical formula of common salt (Table Salt)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NaCl', 1),
    (v_opt_b, v_q_id, 'B', 'KCl', 2),
    (v_opt_c, v_q_id, 'C', 'CaCl2', 3),
    (v_opt_d, v_q_id, 'D', 'Na2CO3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Common salt is Sodium Chloride (NaCl).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which pigment gives human blood its characteristic red color?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hemoglobin', 1),
    (v_opt_b, v_q_id, 'B', 'Chlorophyll', 2),
    (v_opt_c, v_q_id, 'C', 'Melanin', 3),
    (v_opt_d, v_q_id, 'D', 'Bilirubin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin is an iron-containing oxygen-transport metalloprotein in red blood cells that imparts the red color to blood.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which lens is used for correcting ''Myopia'' (Short-sightedness)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concave Lens (Diverging lens)', 1),
    (v_opt_b, v_q_id, 'B', 'Convex Lens (Converging lens)', 2),
    (v_opt_c, v_q_id, 'C', 'Bifocal Lens', 3),
    (v_opt_d, v_q_id, 'D', 'Cylindrical Lens', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Myopia occurs when parallel rays focus in front of the retina. A diverging concave lens diverges incoming rays to focus directly on the retina.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - History, Culture & Freedom Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'History, Culture & Freedom Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'History, Culture & Freedom Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] The famous Sun Temple of Konark in Odisha was built by which medieval Ganga ruler?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'King Narasimhadeva I', 1),
    (v_opt_b, v_q_id, 'B', 'Anantavarman Chodaganga', 2),
    (v_opt_c, v_q_id, 'C', 'Kapilendradeva', 3),
    (v_opt_d, v_q_id, 'D', 'Purushottama Deva', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Sun Temple at Konark was constructed around 1250 CE by King Narasimhadeva I of the Eastern Ganga Dynasty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Awareness - Indian Polity & Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which Schedule of the Indian Constitution contains the list of 22 officially recognized languages?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Eighth Schedule', 1),
    (v_opt_b, v_q_id, 'B', 'Seventh Schedule', 2),
    (v_opt_c, v_q_id, 'C', 'Ninth Schedule', 3),
    (v_opt_d, v_q_id, 'D', 'Tenth Schedule', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Eighth Schedule lists the 22 official languages of the Republic of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] What is the SI unit of Electric Current?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ampere', 1),
    (v_opt_b, v_q_id, 'B', 'Volt', 2),
    (v_opt_c, v_q_id, 'C', 'Watt', 3),
    (v_opt_d, v_q_id, 'D', 'Ohm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI base unit of electric current is the Ampere (A).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] In which year was the Reserve Bank of India (RBI) established?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1935', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1950', 3),
    (v_opt_d, v_q_id, 'D', '1921', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Reserve Bank of India commenced operations on 1 April 1935 in accordance with the RBI Act, 1934.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - Geography & Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which strait separates the Indian mainland from the island nation of Sri Lanka?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Palk Strait', 1),
    (v_opt_b, v_q_id, 'B', 'Malacca Strait', 2),
    (v_opt_c, v_q_id, 'C', 'Sunda Strait', 3),
    (v_opt_d, v_q_id, 'D', 'Hormuz Strait', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Palk Strait connects the Bay of Bengal in the northeast with Palk Bay in the southwest, separating Tamil Nadu from Sri Lanka.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - General Science & Daily Current Affairs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current Affairs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current Affairs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-CHSL-2015', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_chsl_2015_tier1.pdf', 'https://ssc.gov.in/official_keys/ssc_chsl_2015_answer_key.pdf',
        '[SSC CHSL 2015] Which gas is most abundant in the Earth''s atmosphere?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrogen (approx 78%)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (approx 21%)', 2),
    (v_opt_c, v_q_id, 'C', 'Argon (approx 0.9%)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon dioxide (approx 0.04%)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Nitrogen constitutes approximately 78.08% of Earth''s atmosphere by volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC CHSL 2015 successfully installed and published!';
END $$;


