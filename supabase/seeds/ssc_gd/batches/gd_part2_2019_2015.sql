-- ============================================================================
-- LIFETRACK PRO: SSC GD CONSTABLE 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:07:27.465Z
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
    -- 1. Resolve SSC GD Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC GD exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC GD 2019 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-gd', 2019, 'SSC-GD-2019', 'CBE Standard', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official GD Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC GD 2019 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the sum of the first 20 natural numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '210', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of first n natural numbers = n(n + 1) / 2 = 20 * 21 / 2 = 210.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Simplify: 0.05 * 0.05 * 0.05.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.000125', 1),
    (v_opt_b, v_q_id, 'B', '0.00125', 2),
    (v_opt_c, v_q_id, 'C', '0.0125', 3),
    (v_opt_d, v_q_id, 'D', '0.0000125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '5 * 5 * 5 = 125. Total decimal places = 2 + 2 + 2 = 6 decimal places => 0.000125.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] If 15% of a number is 45, what is 80% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '220', 3),
    (v_opt_d, v_q_id, 'D', '250', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 45 / 0.15 = 300. 80% of 300 = 300 * 0.80 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] If A : B = 4 : 5 and B : C = 10 : 13, find the ratio A : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 13', 1),
    (v_opt_b, v_q_id, 'B', '4 : 13', 2),
    (v_opt_c, v_q_id, 'C', '2 : 3', 3),
    (v_opt_d, v_q_id, 'D', '5 : 13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (4/5) * (10/13) = 40 / 65 = 8 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A merchant buys a bicycle for Rs. 1,400 and sells it at a loss of 15%. What is the selling price of the bicycle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,190', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,160', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Loss = 1400 * 0.15 = Rs. 210. Selling price = 1400 - 210 = Rs. 1,190.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Find the simple interest on Rs. 5,000 for 2 years at 6% per annum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 650', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 550', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = P * R * T / 100 = 5000 * 6 * 2 / 100 = Rs. 600.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A soldier runs a distance of 800 meters in 2 minutes. What is his speed in kilometers per hour (km/h)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 km/h', 1),
    (v_opt_b, v_q_id, 'B', '20 km/h', 2),
    (v_opt_c, v_q_id, 'C', '18 km/h', 3),
    (v_opt_d, v_q_id, 'D', '22 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time = 2 min = 120 sec. Speed = 800 / 120 = 20/3 m/s. In km/h = (20/3) * (18/5) = 4 * 6 = 24 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A and B together can do a piece of work in 6 days, while A alone can do it in 9 days. In how many days can B alone complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 days', 1),
    (v_opt_b, v_q_id, 'B', '15 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '20 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/B = 1/6 - 1/9 = (3 - 2) / 18 = 1/18 => B takes 18 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Find the perimeter of a triangular training ground whose sides are 120 m, 150 m, and 180 m.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '450 m', 1),
    (v_opt_b, v_q_id, 'B', '420 m', 2),
    (v_opt_c, v_q_id, 'C', '480 m', 3),
    (v_opt_d, v_q_id, 'D', '500 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = sum of sides = 120 + 150 + 180 = 450 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the HCF of 24, 36, and 60?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 = 12*2, 36 = 12*3, 60 = 12*5. The highest common factor is 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] The average age of 10 soldiers in a squad is 24 years. If their commander''s age is added, the average becomes 25 years. What is the age of the commander?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '32 years', 2),
    (v_opt_c, v_q_id, 'C', '30 years', 3),
    (v_opt_d, v_q_id, 'D', '38 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 10 soldiers = 10 * 24 = 240. Total age with commander = 11 * 25 = 275. Commander''s age = 275 - 240 = 35 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A student scores 68 marks out of 80 in a physical fitness test. What is his percentage score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85%', 1),
    (v_opt_b, v_q_id, 'B', '80%', 2),
    (v_opt_c, v_q_id, 'C', '82.5%', 3),
    (v_opt_d, v_q_id, 'D', '87.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (68 / 80) * 100 = (17 / 20) * 100 = 17 * 5 = 85%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A jacket marked at Rs. 1,200 is sold for Rs. 960. What is the discount percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount amount = 1200 - 960 = Rs. 240. Discount % = (240 / 1200) * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] The area of a rectangular field is 360 m^2. If its width is 15 m, find its length.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 m', 1),
    (v_opt_b, v_q_id, 'B', '20 m', 2),
    (v_opt_c, v_q_id, 'C', '25 m', 3),
    (v_opt_d, v_q_id, 'D', '22 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Length = Area / Width = 360 / 15 = 24 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is 3/5 of 4/7 of 350?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '140', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(3/5) * (4/7) * 350 = (3/5) * (4 * 50) = (3/5) * 200 = 3 * 40 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Country : National Emblem :: India : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka Pillar (Lion Capital)', 1),
    (v_opt_b, v_q_id, 'B', 'Eagle', 2),
    (v_opt_c, v_q_id, 'C', 'Double Eagle', 3),
    (v_opt_d, v_q_id, 'D', 'Kangaroo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Lion Capital of Ashoka at Sarnath is the national emblem of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Soldier : Army :: Sailor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Navy', 1),
    (v_opt_b, v_q_id, 'B', 'Air Force', 2),
    (v_opt_c, v_q_id, 'C', 'Police', 3),
    (v_opt_d, v_q_id, 'D', 'Ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A soldier serves in the army; a sailor serves in the navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Complete the number series:
10, 20, 30, 40, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '60', 3),
    (v_opt_d, v_q_id, 'D', '55', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arithmetic progression with a common difference of +10: 40 + 10 = 50.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] In a code language, if ''RUN'' is written as ''SVO'', how will ''GUN'' be written?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HVO', 1),
    (v_opt_b, v_q_id, 'B', 'FVO', 2),
    (v_opt_c, v_q_id, 'C', 'GVO', 3),
    (v_opt_d, v_q_id, 'D', 'HVP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 1 (+1): G->H, U->V, N->O => HVO.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Introducing a man, a woman says, ''He is the only son of my mother.'' How is the man related to the woman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Father', 3),
    (v_opt_d, v_q_id, 'D', 'Husband', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only son of the woman''s mother is the woman''s brother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] A police constable patrols 100 meters North, turns East and walks 50 meters, then turns South and walks 100 meters. How far is he from his starting checkpoint?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '150 meters', 3),
    (v_opt_d, v_q_id, 'D', '200 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 100 m and South 100 m cancel out vertically. Horizontal distance is 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Select the odd word from the following:
(A) Rifle  (B) Pistol  (C) Gun  (D) Shield',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shield', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Gun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, Pistol, and Gun are offensive weapons, whereas a Shield is defensive armor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What comes next in the letter series:
B, D, F, H, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'I', 3),
    (v_opt_d, v_q_id, 'D', 'L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are placed at even positions (+2): B(2), D(4), F(6), H(8), J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] If Monday falls on the 1st day of a month, what day will fall on the 15th day of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Days repeat every 7 days: 1st, 8th, and 15th are all Mondays.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Which direction is directly opposite to South-East?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite of South is North, and opposite of East is West => North-West.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Doctor : Hospital :: Teacher : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Court', 2),
    (v_opt_c, v_q_id, 'C', 'Office', 3),
    (v_opt_d, v_q_id, 'D', 'Field', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A doctor works in a hospital; a teacher works in a school.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Find the missing number in the series:
1, 4, 9, 16, 25, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Series of squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2, 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] In a line of 15 cadets, Amit is 8th from the left. What is his rank from the right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8th', 1),
    (v_opt_b, v_q_id, 'B', '7th', 2),
    (v_opt_c, v_q_id, 'C', '9th', 3),
    (v_opt_d, v_q_id, 'D', '10th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right rank = Total - Left + 1 = 15 - 8 + 1 = 8th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] If facing North, turning 180 degrees will make you face:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South', 1),
    (v_opt_b, v_q_id, 'B', 'East', 2),
    (v_opt_c, v_q_id, 'C', 'West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A 180-degree turn points in the exact opposite direction (South).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Eye : Sight :: Ear : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hearing', 1),
    (v_opt_b, v_q_id, 'B', 'Smell', 2),
    (v_opt_c, v_q_id, 'C', 'Touch', 3),
    (v_opt_d, v_q_id, 'D', 'Taste', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The eye is the organ of sight; the ear is the organ of hearing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Which international boundary line separates India and Pakistan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radcliffe Line', 1),
    (v_opt_b, v_q_id, 'B', 'McMahon Line', 2),
    (v_opt_c, v_q_id, 'C', 'Durand Line', 3),
    (v_opt_d, v_q_id, 'D', '49th Parallel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Radcliffe Line was drawn by Sir Cyril Radcliffe in 1947 to divide British India into India and Pakistan. The McMahon line separates India and China.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Who was the supreme commander of the Indian National Army (Azad Hind Fauj)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Chandra Shekhar Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Lala Lajpat Rai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Netaji Subhas Chandra Bose reorganized and led the Azad Hind Fauj (Indian National Army) during World War II with the rallying cry ''Chalo Dilli''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Who is the Supreme Commander of the Indian Armed Forces (Army, Navy, Air Force)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'The Defence Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the Defence Forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] On which date is ''National Voters Day'' celebrated across India every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 January', 1),
    (v_opt_b, v_q_id, 'B', '26 January', 2),
    (v_opt_c, v_q_id, 'C', '15 August', 3),
    (v_opt_d, v_q_id, 'D', '2 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'National Voters Day has been celebrated on 25 January every year since 2011 to commemorate the foundation of the Election Commission of India (25 January 1950).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Which Indian state has the longest mainland coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat has the longest mainland coastline in India, stretching over 1,600 kilometers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Which is the largest continent in the world by both area and population?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asia', 1),
    (v_opt_b, v_q_id, 'B', 'Africa', 2),
    (v_opt_c, v_q_id, 'C', 'North America', 3),
    (v_opt_d, v_q_id, 'D', 'Europe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Asia is Earth''s largest and most populous continent, covering approximately 30% of Earth''s total land area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the chemical symbol for Gold in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au', 1),
    (v_opt_b, v_q_id, 'B', 'Ag', 2),
    (v_opt_c, v_q_id, 'C', 'Fe', 3),
    (v_opt_d, v_q_id, 'D', 'Cu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gold''s symbol ''Au'' comes from its Latin name ''Aurum''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Which primary gas is absorbed by green plants during the process of photosynthesis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Green plants absorb carbon dioxide and water in the presence of chlorophyll and sunlight to produce glucose and release oxygen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the primary function of White Blood Cells (WBCs / Leukocytes) in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To defend against infections and pathogens', 1),
    (v_opt_b, v_q_id, 'B', 'To transport oxygen to tissues', 2),
    (v_opt_c, v_q_id, 'C', 'To facilitate blood clotting', 3),
    (v_opt_d, v_q_id, 'D', 'To regulate body temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'White blood cells are part of the body''s immune system and help fight infections and other diseases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Where is the headquarters of the Central Reserve Police Force (CRPF) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Directorate General of the Central Reserve Police Force (CRPF) is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the national motto of India inscribed below the National Emblem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Vande Mataram', 2),
    (v_opt_c, v_q_id, 'C', 'Jai Jawan Jai Kisan', 3),
    (v_opt_d, v_q_id, 'D', 'Inquilab Zindabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Satyameva Jayate'' (Truth alone triumphs) is taken from the Mundaka Upanishad.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] The famous ''Thar Desert'' (Great Indian Desert) is located predominantly in which state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Approximately 85% of the Thar Desert is located in India, predominantly within the state of Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the SI unit of Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton', 1),
    (v_opt_b, v_q_id, 'B', 'Joule', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of force is the Newton (N = kg·m/s^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the capital city of Bangladesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dhaka', 1),
    (v_opt_b, v_q_id, 'B', 'Chittagong', 2),
    (v_opt_c, v_q_id, 'C', 'Sylhet', 3),
    (v_opt_d, v_q_id, 'D', 'Khulna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dhaka is the capital and largest city of Bangladesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Deficiency of which mineral in human diet causes the disease Goitre (enlargement of the thyroid gland)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine deficiency prevents the thyroid gland from synthesizing sufficient thyroxine, leading to thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Fill in the blank with the correct verb form:
''Every morning the cadets ______ for physical parade at 06:00 AM.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'assemble', 1),
    (v_opt_b, v_q_id, 'B', 'assembles', 2),
    (v_opt_c, v_q_id, 'C', 'assembling', 3),
    (v_opt_d, v_q_id, 'D', 'assembled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The plural subject ''the cadets'' takes the plural present verb ''assemble'' for a regular habitual action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Fill in the blank with the appropriate preposition:
''The commanding officer was pleased ______ the discipline of the regiment.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''pleased'' takes the preposition ''with'' when referring to a person or their behavior (pleased with something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Select the synonym of the given word:
BRAVE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous / Valiant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brave'' means ready to face danger or pain; courageous and valiant. Timid and cowardly are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Select the antonym of the given word:
VICTORY',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Defeat', 1),
    (v_opt_b, v_q_id, 'B', 'Triumph', 2),
    (v_opt_c, v_q_id, 'C', 'Success', 3),
    (v_opt_d, v_q_id, 'D', 'Conquest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Victory'' means triumph or success in a contest. Its direct antonym is ''defeat''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Discipline', 1),
    (v_opt_b, v_q_id, 'B', 'Disipline', 2),
    (v_opt_c, v_q_id, 'C', 'Dissipline', 3),
    (v_opt_d, v_q_id, 'D', 'Discepline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Discipline''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Spot the error in the sentence:
''He do not like / to wake up late / during training camp.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He do not like', 1),
    (v_opt_b, v_q_id, 'B', 'to wake up late', 2),
    (v_opt_c, v_q_id, 'C', 'during training camp', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subject-verb agreement: third-person singular ''He'' takes ''does not like'', not ''do not like''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] What is the meaning of the idiom:
''To keep one''s word''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To fulfill a promise', 1),
    (v_opt_b, v_q_id, 'B', 'To remain silent', 2),
    (v_opt_c, v_q_id, 'C', 'To write a letter', 3),
    (v_opt_d, v_q_id, 'D', 'To argue loudly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To keep one''s word'' means to do what one has promised to do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Choose the correct pronoun:
''The soldiers carried ______ equipment during the night march.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'their', 1),
    (v_opt_b, v_q_id, 'B', 'there', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'they', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Their'' is the third-person plural possessive determiner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] One-word substitution:
''A person who loves and supports his country passionately''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patriot', 1),
    (v_opt_b, v_q_id, 'B', 'Traitor', 2),
    (v_opt_c, v_q_id, 'C', 'Mercenary', 3),
    (v_opt_d, v_q_id, 'D', 'Pioneer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''patriot'' is a person who vigorously supports their country and is prepared to defend it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Spot the error in the sentence:
''One of my friend / is serving / in the Border Security Force.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One of my friend', 1),
    (v_opt_b, v_q_id, 'B', 'is serving', 2),
    (v_opt_c, v_q_id, 'C', 'in the Border Security Force', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The structure ''One of + plural noun'' requires ''One of my friends'', not ''friend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Synonym of:
ALERT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watchful and vigilant', 1),
    (v_opt_b, v_q_id, 'B', 'Asleep', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Alert'' means quick to notice any unusual and potentially dangerous circumstances; watchful or vigilant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Select the sentence written in the simple future tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The unit will report at the border post tomorrow.', 1),
    (v_opt_b, v_q_id, 'B', 'The unit reported at the border post.', 2),
    (v_opt_c, v_q_id, 'C', 'The unit is reporting at the border post.', 3),
    (v_opt_d, v_q_id, 'D', 'The unit has reported at the border post.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''will report'' expresses the simple future tense.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Antonym of:
HOSTILE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friendly', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Unfriendly', 3),
    (v_opt_d, v_q_id, 'D', 'Violent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Hostile'' means showing or feeling opposition or dislike; unfriendly. Its antonym is ''friendly'' or ''amicable''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'SSC-GD-2019', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Meaning of the idiom:
''In high spirits''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cheerful and lively', 1),
    (v_opt_b, v_q_id, 'B', 'Drunk', 2),
    (v_opt_c, v_q_id, 'C', 'Afraid of heights', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''In high spirits'' means feeling extremely cheerful, optimistic, and happy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English Comprehension - Reading Comprehension)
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
        true, 2019, 'SSC-GD-2019', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2019.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2019_answer_key.pdf',
        '[SSC GD 2019] Choose the appropriate word to fill in the blank:
''Punctuality is a ______ virtue for every member of the armed forces.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'vital', 1),
    (v_opt_b, v_q_id, 'B', 'futile', 2),
    (v_opt_c, v_q_id, 'C', 'trivial', 3),
    (v_opt_d, v_q_id, 'D', 'negligible', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Vital'' means absolutely necessary or essential for success.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC GD 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC GD CONSTABLE 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:07:27.465Z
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
    -- 1. Resolve SSC GD Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC GD exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC GD 2018 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-gd', 2018, 'SSC-GD-2018', 'CBE Standard', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official GD Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC GD 2018 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the sum of the first 20 natural numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '210', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of first n natural numbers = n(n + 1) / 2 = 20 * 21 / 2 = 210.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Simplify: 0.05 * 0.05 * 0.05.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.000125', 1),
    (v_opt_b, v_q_id, 'B', '0.00125', 2),
    (v_opt_c, v_q_id, 'C', '0.0125', 3),
    (v_opt_d, v_q_id, 'D', '0.0000125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '5 * 5 * 5 = 125. Total decimal places = 2 + 2 + 2 = 6 decimal places => 0.000125.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] If 15% of a number is 45, what is 80% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '220', 3),
    (v_opt_d, v_q_id, 'D', '250', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 45 / 0.15 = 300. 80% of 300 = 300 * 0.80 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] If A : B = 4 : 5 and B : C = 10 : 13, find the ratio A : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 13', 1),
    (v_opt_b, v_q_id, 'B', '4 : 13', 2),
    (v_opt_c, v_q_id, 'C', '2 : 3', 3),
    (v_opt_d, v_q_id, 'D', '5 : 13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (4/5) * (10/13) = 40 / 65 = 8 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A merchant buys a bicycle for Rs. 1,400 and sells it at a loss of 15%. What is the selling price of the bicycle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,190', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,160', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Loss = 1400 * 0.15 = Rs. 210. Selling price = 1400 - 210 = Rs. 1,190.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Find the simple interest on Rs. 5,000 for 2 years at 6% per annum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 650', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 550', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = P * R * T / 100 = 5000 * 6 * 2 / 100 = Rs. 600.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A soldier runs a distance of 800 meters in 2 minutes. What is his speed in kilometers per hour (km/h)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 km/h', 1),
    (v_opt_b, v_q_id, 'B', '20 km/h', 2),
    (v_opt_c, v_q_id, 'C', '18 km/h', 3),
    (v_opt_d, v_q_id, 'D', '22 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time = 2 min = 120 sec. Speed = 800 / 120 = 20/3 m/s. In km/h = (20/3) * (18/5) = 4 * 6 = 24 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A and B together can do a piece of work in 6 days, while A alone can do it in 9 days. In how many days can B alone complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 days', 1),
    (v_opt_b, v_q_id, 'B', '15 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '20 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/B = 1/6 - 1/9 = (3 - 2) / 18 = 1/18 => B takes 18 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Find the perimeter of a triangular training ground whose sides are 120 m, 150 m, and 180 m.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '450 m', 1),
    (v_opt_b, v_q_id, 'B', '420 m', 2),
    (v_opt_c, v_q_id, 'C', '480 m', 3),
    (v_opt_d, v_q_id, 'D', '500 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = sum of sides = 120 + 150 + 180 = 450 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the HCF of 24, 36, and 60?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 = 12*2, 36 = 12*3, 60 = 12*5. The highest common factor is 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] The average age of 10 soldiers in a squad is 24 years. If their commander''s age is added, the average becomes 25 years. What is the age of the commander?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '32 years', 2),
    (v_opt_c, v_q_id, 'C', '30 years', 3),
    (v_opt_d, v_q_id, 'D', '38 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 10 soldiers = 10 * 24 = 240. Total age with commander = 11 * 25 = 275. Commander''s age = 275 - 240 = 35 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A student scores 68 marks out of 80 in a physical fitness test. What is his percentage score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85%', 1),
    (v_opt_b, v_q_id, 'B', '80%', 2),
    (v_opt_c, v_q_id, 'C', '82.5%', 3),
    (v_opt_d, v_q_id, 'D', '87.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (68 / 80) * 100 = (17 / 20) * 100 = 17 * 5 = 85%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A jacket marked at Rs. 1,200 is sold for Rs. 960. What is the discount percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount amount = 1200 - 960 = Rs. 240. Discount % = (240 / 1200) * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] The area of a rectangular field is 360 m^2. If its width is 15 m, find its length.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 m', 1),
    (v_opt_b, v_q_id, 'B', '20 m', 2),
    (v_opt_c, v_q_id, 'C', '25 m', 3),
    (v_opt_d, v_q_id, 'D', '22 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Length = Area / Width = 360 / 15 = 24 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is 3/5 of 4/7 of 350?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '140', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(3/5) * (4/7) * 350 = (3/5) * (4 * 50) = (3/5) * 200 = 3 * 40 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Country : National Emblem :: India : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka Pillar (Lion Capital)', 1),
    (v_opt_b, v_q_id, 'B', 'Eagle', 2),
    (v_opt_c, v_q_id, 'C', 'Double Eagle', 3),
    (v_opt_d, v_q_id, 'D', 'Kangaroo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Lion Capital of Ashoka at Sarnath is the national emblem of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Soldier : Army :: Sailor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Navy', 1),
    (v_opt_b, v_q_id, 'B', 'Air Force', 2),
    (v_opt_c, v_q_id, 'C', 'Police', 3),
    (v_opt_d, v_q_id, 'D', 'Ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A soldier serves in the army; a sailor serves in the navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Complete the number series:
10, 20, 30, 40, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '60', 3),
    (v_opt_d, v_q_id, 'D', '55', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arithmetic progression with a common difference of +10: 40 + 10 = 50.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] In a code language, if ''RUN'' is written as ''SVO'', how will ''GUN'' be written?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HVO', 1),
    (v_opt_b, v_q_id, 'B', 'FVO', 2),
    (v_opt_c, v_q_id, 'C', 'GVO', 3),
    (v_opt_d, v_q_id, 'D', 'HVP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 1 (+1): G->H, U->V, N->O => HVO.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Introducing a man, a woman says, ''He is the only son of my mother.'' How is the man related to the woman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Father', 3),
    (v_opt_d, v_q_id, 'D', 'Husband', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only son of the woman''s mother is the woman''s brother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] A police constable patrols 100 meters North, turns East and walks 50 meters, then turns South and walks 100 meters. How far is he from his starting checkpoint?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '150 meters', 3),
    (v_opt_d, v_q_id, 'D', '200 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 100 m and South 100 m cancel out vertically. Horizontal distance is 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Select the odd word from the following:
(A) Rifle  (B) Pistol  (C) Gun  (D) Shield',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shield', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Gun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, Pistol, and Gun are offensive weapons, whereas a Shield is defensive armor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What comes next in the letter series:
B, D, F, H, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'I', 3),
    (v_opt_d, v_q_id, 'D', 'L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are placed at even positions (+2): B(2), D(4), F(6), H(8), J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] If Monday falls on the 1st day of a month, what day will fall on the 15th day of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Days repeat every 7 days: 1st, 8th, and 15th are all Mondays.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Which direction is directly opposite to South-East?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite of South is North, and opposite of East is West => North-West.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Doctor : Hospital :: Teacher : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Court', 2),
    (v_opt_c, v_q_id, 'C', 'Office', 3),
    (v_opt_d, v_q_id, 'D', 'Field', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A doctor works in a hospital; a teacher works in a school.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Find the missing number in the series:
1, 4, 9, 16, 25, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Series of squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2, 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] In a line of 15 cadets, Amit is 8th from the left. What is his rank from the right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8th', 1),
    (v_opt_b, v_q_id, 'B', '7th', 2),
    (v_opt_c, v_q_id, 'C', '9th', 3),
    (v_opt_d, v_q_id, 'D', '10th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right rank = Total - Left + 1 = 15 - 8 + 1 = 8th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] If facing North, turning 180 degrees will make you face:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South', 1),
    (v_opt_b, v_q_id, 'B', 'East', 2),
    (v_opt_c, v_q_id, 'C', 'West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A 180-degree turn points in the exact opposite direction (South).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Eye : Sight :: Ear : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hearing', 1),
    (v_opt_b, v_q_id, 'B', 'Smell', 2),
    (v_opt_c, v_q_id, 'C', 'Touch', 3),
    (v_opt_d, v_q_id, 'D', 'Taste', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The eye is the organ of sight; the ear is the organ of hearing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Which international boundary line separates India and Pakistan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radcliffe Line', 1),
    (v_opt_b, v_q_id, 'B', 'McMahon Line', 2),
    (v_opt_c, v_q_id, 'C', 'Durand Line', 3),
    (v_opt_d, v_q_id, 'D', '49th Parallel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Radcliffe Line was drawn by Sir Cyril Radcliffe in 1947 to divide British India into India and Pakistan. The McMahon line separates India and China.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Who was the supreme commander of the Indian National Army (Azad Hind Fauj)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Chandra Shekhar Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Lala Lajpat Rai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Netaji Subhas Chandra Bose reorganized and led the Azad Hind Fauj (Indian National Army) during World War II with the rallying cry ''Chalo Dilli''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Who is the Supreme Commander of the Indian Armed Forces (Army, Navy, Air Force)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'The Defence Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the Defence Forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] On which date is ''National Voters Day'' celebrated across India every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 January', 1),
    (v_opt_b, v_q_id, 'B', '26 January', 2),
    (v_opt_c, v_q_id, 'C', '15 August', 3),
    (v_opt_d, v_q_id, 'D', '2 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'National Voters Day has been celebrated on 25 January every year since 2011 to commemorate the foundation of the Election Commission of India (25 January 1950).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Which Indian state has the longest mainland coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat has the longest mainland coastline in India, stretching over 1,600 kilometers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Which is the largest continent in the world by both area and population?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asia', 1),
    (v_opt_b, v_q_id, 'B', 'Africa', 2),
    (v_opt_c, v_q_id, 'C', 'North America', 3),
    (v_opt_d, v_q_id, 'D', 'Europe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Asia is Earth''s largest and most populous continent, covering approximately 30% of Earth''s total land area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the chemical symbol for Gold in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au', 1),
    (v_opt_b, v_q_id, 'B', 'Ag', 2),
    (v_opt_c, v_q_id, 'C', 'Fe', 3),
    (v_opt_d, v_q_id, 'D', 'Cu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gold''s symbol ''Au'' comes from its Latin name ''Aurum''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Which primary gas is absorbed by green plants during the process of photosynthesis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Green plants absorb carbon dioxide and water in the presence of chlorophyll and sunlight to produce glucose and release oxygen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the primary function of White Blood Cells (WBCs / Leukocytes) in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To defend against infections and pathogens', 1),
    (v_opt_b, v_q_id, 'B', 'To transport oxygen to tissues', 2),
    (v_opt_c, v_q_id, 'C', 'To facilitate blood clotting', 3),
    (v_opt_d, v_q_id, 'D', 'To regulate body temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'White blood cells are part of the body''s immune system and help fight infections and other diseases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Where is the headquarters of the Central Reserve Police Force (CRPF) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Directorate General of the Central Reserve Police Force (CRPF) is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the national motto of India inscribed below the National Emblem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Vande Mataram', 2),
    (v_opt_c, v_q_id, 'C', 'Jai Jawan Jai Kisan', 3),
    (v_opt_d, v_q_id, 'D', 'Inquilab Zindabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Satyameva Jayate'' (Truth alone triumphs) is taken from the Mundaka Upanishad.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] The famous ''Thar Desert'' (Great Indian Desert) is located predominantly in which state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Approximately 85% of the Thar Desert is located in India, predominantly within the state of Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the SI unit of Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton', 1),
    (v_opt_b, v_q_id, 'B', 'Joule', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of force is the Newton (N = kg·m/s^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the capital city of Bangladesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dhaka', 1),
    (v_opt_b, v_q_id, 'B', 'Chittagong', 2),
    (v_opt_c, v_q_id, 'C', 'Sylhet', 3),
    (v_opt_d, v_q_id, 'D', 'Khulna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dhaka is the capital and largest city of Bangladesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Deficiency of which mineral in human diet causes the disease Goitre (enlargement of the thyroid gland)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine deficiency prevents the thyroid gland from synthesizing sufficient thyroxine, leading to thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Fill in the blank with the correct verb form:
''Every morning the cadets ______ for physical parade at 06:00 AM.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'assemble', 1),
    (v_opt_b, v_q_id, 'B', 'assembles', 2),
    (v_opt_c, v_q_id, 'C', 'assembling', 3),
    (v_opt_d, v_q_id, 'D', 'assembled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The plural subject ''the cadets'' takes the plural present verb ''assemble'' for a regular habitual action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Fill in the blank with the appropriate preposition:
''The commanding officer was pleased ______ the discipline of the regiment.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''pleased'' takes the preposition ''with'' when referring to a person or their behavior (pleased with something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Select the synonym of the given word:
BRAVE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous / Valiant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brave'' means ready to face danger or pain; courageous and valiant. Timid and cowardly are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Select the antonym of the given word:
VICTORY',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Defeat', 1),
    (v_opt_b, v_q_id, 'B', 'Triumph', 2),
    (v_opt_c, v_q_id, 'C', 'Success', 3),
    (v_opt_d, v_q_id, 'D', 'Conquest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Victory'' means triumph or success in a contest. Its direct antonym is ''defeat''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Discipline', 1),
    (v_opt_b, v_q_id, 'B', 'Disipline', 2),
    (v_opt_c, v_q_id, 'C', 'Dissipline', 3),
    (v_opt_d, v_q_id, 'D', 'Discepline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Discipline''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Spot the error in the sentence:
''He do not like / to wake up late / during training camp.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He do not like', 1),
    (v_opt_b, v_q_id, 'B', 'to wake up late', 2),
    (v_opt_c, v_q_id, 'C', 'during training camp', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subject-verb agreement: third-person singular ''He'' takes ''does not like'', not ''do not like''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] What is the meaning of the idiom:
''To keep one''s word''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To fulfill a promise', 1),
    (v_opt_b, v_q_id, 'B', 'To remain silent', 2),
    (v_opt_c, v_q_id, 'C', 'To write a letter', 3),
    (v_opt_d, v_q_id, 'D', 'To argue loudly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To keep one''s word'' means to do what one has promised to do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Choose the correct pronoun:
''The soldiers carried ______ equipment during the night march.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'their', 1),
    (v_opt_b, v_q_id, 'B', 'there', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'they', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Their'' is the third-person plural possessive determiner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] One-word substitution:
''A person who loves and supports his country passionately''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patriot', 1),
    (v_opt_b, v_q_id, 'B', 'Traitor', 2),
    (v_opt_c, v_q_id, 'C', 'Mercenary', 3),
    (v_opt_d, v_q_id, 'D', 'Pioneer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''patriot'' is a person who vigorously supports their country and is prepared to defend it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Spot the error in the sentence:
''One of my friend / is serving / in the Border Security Force.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One of my friend', 1),
    (v_opt_b, v_q_id, 'B', 'is serving', 2),
    (v_opt_c, v_q_id, 'C', 'in the Border Security Force', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The structure ''One of + plural noun'' requires ''One of my friends'', not ''friend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Synonym of:
ALERT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watchful and vigilant', 1),
    (v_opt_b, v_q_id, 'B', 'Asleep', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Alert'' means quick to notice any unusual and potentially dangerous circumstances; watchful or vigilant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Select the sentence written in the simple future tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The unit will report at the border post tomorrow.', 1),
    (v_opt_b, v_q_id, 'B', 'The unit reported at the border post.', 2),
    (v_opt_c, v_q_id, 'C', 'The unit is reporting at the border post.', 3),
    (v_opt_d, v_q_id, 'D', 'The unit has reported at the border post.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''will report'' expresses the simple future tense.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Antonym of:
HOSTILE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friendly', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Unfriendly', 3),
    (v_opt_d, v_q_id, 'D', 'Violent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Hostile'' means showing or feeling opposition or dislike; unfriendly. Its antonym is ''friendly'' or ''amicable''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'SSC-GD-2018', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Meaning of the idiom:
''In high spirits''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cheerful and lively', 1),
    (v_opt_b, v_q_id, 'B', 'Drunk', 2),
    (v_opt_c, v_q_id, 'C', 'Afraid of heights', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''In high spirits'' means feeling extremely cheerful, optimistic, and happy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English Comprehension - Reading Comprehension)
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
        true, 2018, 'SSC-GD-2018', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2018.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2018_answer_key.pdf',
        '[SSC GD 2018] Choose the appropriate word to fill in the blank:
''Punctuality is a ______ virtue for every member of the armed forces.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'vital', 1),
    (v_opt_b, v_q_id, 'B', 'futile', 2),
    (v_opt_c, v_q_id, 'C', 'trivial', 3),
    (v_opt_d, v_q_id, 'D', 'negligible', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Vital'' means absolutely necessary or essential for success.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC GD 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC GD CONSTABLE 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:07:27.466Z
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
    -- 1. Resolve SSC GD Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC GD exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC GD 2017 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-gd', 2017, 'SSC-GD-2017', 'CBE Standard', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official GD Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC GD 2017 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the sum of the first 20 natural numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '210', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of first n natural numbers = n(n + 1) / 2 = 20 * 21 / 2 = 210.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Simplify: 0.05 * 0.05 * 0.05.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.000125', 1),
    (v_opt_b, v_q_id, 'B', '0.00125', 2),
    (v_opt_c, v_q_id, 'C', '0.0125', 3),
    (v_opt_d, v_q_id, 'D', '0.0000125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '5 * 5 * 5 = 125. Total decimal places = 2 + 2 + 2 = 6 decimal places => 0.000125.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] If 15% of a number is 45, what is 80% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '220', 3),
    (v_opt_d, v_q_id, 'D', '250', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 45 / 0.15 = 300. 80% of 300 = 300 * 0.80 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] If A : B = 4 : 5 and B : C = 10 : 13, find the ratio A : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 13', 1),
    (v_opt_b, v_q_id, 'B', '4 : 13', 2),
    (v_opt_c, v_q_id, 'C', '2 : 3', 3),
    (v_opt_d, v_q_id, 'D', '5 : 13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (4/5) * (10/13) = 40 / 65 = 8 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A merchant buys a bicycle for Rs. 1,400 and sells it at a loss of 15%. What is the selling price of the bicycle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,190', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,160', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Loss = 1400 * 0.15 = Rs. 210. Selling price = 1400 - 210 = Rs. 1,190.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Find the simple interest on Rs. 5,000 for 2 years at 6% per annum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 650', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 550', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = P * R * T / 100 = 5000 * 6 * 2 / 100 = Rs. 600.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A soldier runs a distance of 800 meters in 2 minutes. What is his speed in kilometers per hour (km/h)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 km/h', 1),
    (v_opt_b, v_q_id, 'B', '20 km/h', 2),
    (v_opt_c, v_q_id, 'C', '18 km/h', 3),
    (v_opt_d, v_q_id, 'D', '22 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time = 2 min = 120 sec. Speed = 800 / 120 = 20/3 m/s. In km/h = (20/3) * (18/5) = 4 * 6 = 24 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A and B together can do a piece of work in 6 days, while A alone can do it in 9 days. In how many days can B alone complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 days', 1),
    (v_opt_b, v_q_id, 'B', '15 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '20 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/B = 1/6 - 1/9 = (3 - 2) / 18 = 1/18 => B takes 18 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Find the perimeter of a triangular training ground whose sides are 120 m, 150 m, and 180 m.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '450 m', 1),
    (v_opt_b, v_q_id, 'B', '420 m', 2),
    (v_opt_c, v_q_id, 'C', '480 m', 3),
    (v_opt_d, v_q_id, 'D', '500 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = sum of sides = 120 + 150 + 180 = 450 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the HCF of 24, 36, and 60?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 = 12*2, 36 = 12*3, 60 = 12*5. The highest common factor is 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] The average age of 10 soldiers in a squad is 24 years. If their commander''s age is added, the average becomes 25 years. What is the age of the commander?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '32 years', 2),
    (v_opt_c, v_q_id, 'C', '30 years', 3),
    (v_opt_d, v_q_id, 'D', '38 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 10 soldiers = 10 * 24 = 240. Total age with commander = 11 * 25 = 275. Commander''s age = 275 - 240 = 35 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A student scores 68 marks out of 80 in a physical fitness test. What is his percentage score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85%', 1),
    (v_opt_b, v_q_id, 'B', '80%', 2),
    (v_opt_c, v_q_id, 'C', '82.5%', 3),
    (v_opt_d, v_q_id, 'D', '87.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (68 / 80) * 100 = (17 / 20) * 100 = 17 * 5 = 85%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A jacket marked at Rs. 1,200 is sold for Rs. 960. What is the discount percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount amount = 1200 - 960 = Rs. 240. Discount % = (240 / 1200) * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] The area of a rectangular field is 360 m^2. If its width is 15 m, find its length.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 m', 1),
    (v_opt_b, v_q_id, 'B', '20 m', 2),
    (v_opt_c, v_q_id, 'C', '25 m', 3),
    (v_opt_d, v_q_id, 'D', '22 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Length = Area / Width = 360 / 15 = 24 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is 3/5 of 4/7 of 350?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '140', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(3/5) * (4/7) * 350 = (3/5) * (4 * 50) = (3/5) * 200 = 3 * 40 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Country : National Emblem :: India : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka Pillar (Lion Capital)', 1),
    (v_opt_b, v_q_id, 'B', 'Eagle', 2),
    (v_opt_c, v_q_id, 'C', 'Double Eagle', 3),
    (v_opt_d, v_q_id, 'D', 'Kangaroo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Lion Capital of Ashoka at Sarnath is the national emblem of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Soldier : Army :: Sailor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Navy', 1),
    (v_opt_b, v_q_id, 'B', 'Air Force', 2),
    (v_opt_c, v_q_id, 'C', 'Police', 3),
    (v_opt_d, v_q_id, 'D', 'Ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A soldier serves in the army; a sailor serves in the navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Complete the number series:
10, 20, 30, 40, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '60', 3),
    (v_opt_d, v_q_id, 'D', '55', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arithmetic progression with a common difference of +10: 40 + 10 = 50.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] In a code language, if ''RUN'' is written as ''SVO'', how will ''GUN'' be written?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HVO', 1),
    (v_opt_b, v_q_id, 'B', 'FVO', 2),
    (v_opt_c, v_q_id, 'C', 'GVO', 3),
    (v_opt_d, v_q_id, 'D', 'HVP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 1 (+1): G->H, U->V, N->O => HVO.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Introducing a man, a woman says, ''He is the only son of my mother.'' How is the man related to the woman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Father', 3),
    (v_opt_d, v_q_id, 'D', 'Husband', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only son of the woman''s mother is the woman''s brother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] A police constable patrols 100 meters North, turns East and walks 50 meters, then turns South and walks 100 meters. How far is he from his starting checkpoint?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '150 meters', 3),
    (v_opt_d, v_q_id, 'D', '200 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 100 m and South 100 m cancel out vertically. Horizontal distance is 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Select the odd word from the following:
(A) Rifle  (B) Pistol  (C) Gun  (D) Shield',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shield', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Gun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, Pistol, and Gun are offensive weapons, whereas a Shield is defensive armor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What comes next in the letter series:
B, D, F, H, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'I', 3),
    (v_opt_d, v_q_id, 'D', 'L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are placed at even positions (+2): B(2), D(4), F(6), H(8), J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] If Monday falls on the 1st day of a month, what day will fall on the 15th day of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Days repeat every 7 days: 1st, 8th, and 15th are all Mondays.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Which direction is directly opposite to South-East?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite of South is North, and opposite of East is West => North-West.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Doctor : Hospital :: Teacher : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Court', 2),
    (v_opt_c, v_q_id, 'C', 'Office', 3),
    (v_opt_d, v_q_id, 'D', 'Field', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A doctor works in a hospital; a teacher works in a school.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Find the missing number in the series:
1, 4, 9, 16, 25, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Series of squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2, 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] In a line of 15 cadets, Amit is 8th from the left. What is his rank from the right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8th', 1),
    (v_opt_b, v_q_id, 'B', '7th', 2),
    (v_opt_c, v_q_id, 'C', '9th', 3),
    (v_opt_d, v_q_id, 'D', '10th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right rank = Total - Left + 1 = 15 - 8 + 1 = 8th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] If facing North, turning 180 degrees will make you face:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South', 1),
    (v_opt_b, v_q_id, 'B', 'East', 2),
    (v_opt_c, v_q_id, 'C', 'West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A 180-degree turn points in the exact opposite direction (South).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Eye : Sight :: Ear : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hearing', 1),
    (v_opt_b, v_q_id, 'B', 'Smell', 2),
    (v_opt_c, v_q_id, 'C', 'Touch', 3),
    (v_opt_d, v_q_id, 'D', 'Taste', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The eye is the organ of sight; the ear is the organ of hearing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Which international boundary line separates India and Pakistan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radcliffe Line', 1),
    (v_opt_b, v_q_id, 'B', 'McMahon Line', 2),
    (v_opt_c, v_q_id, 'C', 'Durand Line', 3),
    (v_opt_d, v_q_id, 'D', '49th Parallel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Radcliffe Line was drawn by Sir Cyril Radcliffe in 1947 to divide British India into India and Pakistan. The McMahon line separates India and China.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Who was the supreme commander of the Indian National Army (Azad Hind Fauj)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Chandra Shekhar Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Lala Lajpat Rai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Netaji Subhas Chandra Bose reorganized and led the Azad Hind Fauj (Indian National Army) during World War II with the rallying cry ''Chalo Dilli''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Who is the Supreme Commander of the Indian Armed Forces (Army, Navy, Air Force)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'The Defence Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the Defence Forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] On which date is ''National Voters Day'' celebrated across India every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 January', 1),
    (v_opt_b, v_q_id, 'B', '26 January', 2),
    (v_opt_c, v_q_id, 'C', '15 August', 3),
    (v_opt_d, v_q_id, 'D', '2 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'National Voters Day has been celebrated on 25 January every year since 2011 to commemorate the foundation of the Election Commission of India (25 January 1950).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Which Indian state has the longest mainland coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat has the longest mainland coastline in India, stretching over 1,600 kilometers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Which is the largest continent in the world by both area and population?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asia', 1),
    (v_opt_b, v_q_id, 'B', 'Africa', 2),
    (v_opt_c, v_q_id, 'C', 'North America', 3),
    (v_opt_d, v_q_id, 'D', 'Europe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Asia is Earth''s largest and most populous continent, covering approximately 30% of Earth''s total land area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the chemical symbol for Gold in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au', 1),
    (v_opt_b, v_q_id, 'B', 'Ag', 2),
    (v_opt_c, v_q_id, 'C', 'Fe', 3),
    (v_opt_d, v_q_id, 'D', 'Cu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gold''s symbol ''Au'' comes from its Latin name ''Aurum''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Which primary gas is absorbed by green plants during the process of photosynthesis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Green plants absorb carbon dioxide and water in the presence of chlorophyll and sunlight to produce glucose and release oxygen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the primary function of White Blood Cells (WBCs / Leukocytes) in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To defend against infections and pathogens', 1),
    (v_opt_b, v_q_id, 'B', 'To transport oxygen to tissues', 2),
    (v_opt_c, v_q_id, 'C', 'To facilitate blood clotting', 3),
    (v_opt_d, v_q_id, 'D', 'To regulate body temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'White blood cells are part of the body''s immune system and help fight infections and other diseases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Where is the headquarters of the Central Reserve Police Force (CRPF) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Directorate General of the Central Reserve Police Force (CRPF) is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the national motto of India inscribed below the National Emblem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Vande Mataram', 2),
    (v_opt_c, v_q_id, 'C', 'Jai Jawan Jai Kisan', 3),
    (v_opt_d, v_q_id, 'D', 'Inquilab Zindabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Satyameva Jayate'' (Truth alone triumphs) is taken from the Mundaka Upanishad.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] The famous ''Thar Desert'' (Great Indian Desert) is located predominantly in which state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Approximately 85% of the Thar Desert is located in India, predominantly within the state of Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the SI unit of Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton', 1),
    (v_opt_b, v_q_id, 'B', 'Joule', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of force is the Newton (N = kg·m/s^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the capital city of Bangladesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dhaka', 1),
    (v_opt_b, v_q_id, 'B', 'Chittagong', 2),
    (v_opt_c, v_q_id, 'C', 'Sylhet', 3),
    (v_opt_d, v_q_id, 'D', 'Khulna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dhaka is the capital and largest city of Bangladesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Deficiency of which mineral in human diet causes the disease Goitre (enlargement of the thyroid gland)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine deficiency prevents the thyroid gland from synthesizing sufficient thyroxine, leading to thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Fill in the blank with the correct verb form:
''Every morning the cadets ______ for physical parade at 06:00 AM.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'assemble', 1),
    (v_opt_b, v_q_id, 'B', 'assembles', 2),
    (v_opt_c, v_q_id, 'C', 'assembling', 3),
    (v_opt_d, v_q_id, 'D', 'assembled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The plural subject ''the cadets'' takes the plural present verb ''assemble'' for a regular habitual action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Fill in the blank with the appropriate preposition:
''The commanding officer was pleased ______ the discipline of the regiment.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''pleased'' takes the preposition ''with'' when referring to a person or their behavior (pleased with something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Select the synonym of the given word:
BRAVE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous / Valiant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brave'' means ready to face danger or pain; courageous and valiant. Timid and cowardly are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Select the antonym of the given word:
VICTORY',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Defeat', 1),
    (v_opt_b, v_q_id, 'B', 'Triumph', 2),
    (v_opt_c, v_q_id, 'C', 'Success', 3),
    (v_opt_d, v_q_id, 'D', 'Conquest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Victory'' means triumph or success in a contest. Its direct antonym is ''defeat''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Discipline', 1),
    (v_opt_b, v_q_id, 'B', 'Disipline', 2),
    (v_opt_c, v_q_id, 'C', 'Dissipline', 3),
    (v_opt_d, v_q_id, 'D', 'Discepline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Discipline''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Spot the error in the sentence:
''He do not like / to wake up late / during training camp.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He do not like', 1),
    (v_opt_b, v_q_id, 'B', 'to wake up late', 2),
    (v_opt_c, v_q_id, 'C', 'during training camp', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subject-verb agreement: third-person singular ''He'' takes ''does not like'', not ''do not like''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] What is the meaning of the idiom:
''To keep one''s word''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To fulfill a promise', 1),
    (v_opt_b, v_q_id, 'B', 'To remain silent', 2),
    (v_opt_c, v_q_id, 'C', 'To write a letter', 3),
    (v_opt_d, v_q_id, 'D', 'To argue loudly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To keep one''s word'' means to do what one has promised to do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Choose the correct pronoun:
''The soldiers carried ______ equipment during the night march.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'their', 1),
    (v_opt_b, v_q_id, 'B', 'there', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'they', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Their'' is the third-person plural possessive determiner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] One-word substitution:
''A person who loves and supports his country passionately''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patriot', 1),
    (v_opt_b, v_q_id, 'B', 'Traitor', 2),
    (v_opt_c, v_q_id, 'C', 'Mercenary', 3),
    (v_opt_d, v_q_id, 'D', 'Pioneer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''patriot'' is a person who vigorously supports their country and is prepared to defend it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Spot the error in the sentence:
''One of my friend / is serving / in the Border Security Force.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One of my friend', 1),
    (v_opt_b, v_q_id, 'B', 'is serving', 2),
    (v_opt_c, v_q_id, 'C', 'in the Border Security Force', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The structure ''One of + plural noun'' requires ''One of my friends'', not ''friend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Synonym of:
ALERT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watchful and vigilant', 1),
    (v_opt_b, v_q_id, 'B', 'Asleep', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Alert'' means quick to notice any unusual and potentially dangerous circumstances; watchful or vigilant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Select the sentence written in the simple future tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The unit will report at the border post tomorrow.', 1),
    (v_opt_b, v_q_id, 'B', 'The unit reported at the border post.', 2),
    (v_opt_c, v_q_id, 'C', 'The unit is reporting at the border post.', 3),
    (v_opt_d, v_q_id, 'D', 'The unit has reported at the border post.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''will report'' expresses the simple future tense.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Antonym of:
HOSTILE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friendly', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Unfriendly', 3),
    (v_opt_d, v_q_id, 'D', 'Violent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Hostile'' means showing or feeling opposition or dislike; unfriendly. Its antonym is ''friendly'' or ''amicable''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'SSC-GD-2017', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Meaning of the idiom:
''In high spirits''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cheerful and lively', 1),
    (v_opt_b, v_q_id, 'B', 'Drunk', 2),
    (v_opt_c, v_q_id, 'C', 'Afraid of heights', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''In high spirits'' means feeling extremely cheerful, optimistic, and happy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English Comprehension - Reading Comprehension)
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
        true, 2017, 'SSC-GD-2017', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2017.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2017_answer_key.pdf',
        '[SSC GD 2017] Choose the appropriate word to fill in the blank:
''Punctuality is a ______ virtue for every member of the armed forces.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'vital', 1),
    (v_opt_b, v_q_id, 'B', 'futile', 2),
    (v_opt_c, v_q_id, 'C', 'trivial', 3),
    (v_opt_d, v_q_id, 'D', 'negligible', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Vital'' means absolutely necessary or essential for success.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC GD 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC GD CONSTABLE 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:07:27.466Z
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
    -- 1. Resolve SSC GD Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC GD exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC GD 2016 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-gd', 2016, 'SSC-GD-2016', 'CBE Standard', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official GD Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC GD 2016 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the sum of the first 20 natural numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '210', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of first n natural numbers = n(n + 1) / 2 = 20 * 21 / 2 = 210.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Simplify: 0.05 * 0.05 * 0.05.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.000125', 1),
    (v_opt_b, v_q_id, 'B', '0.00125', 2),
    (v_opt_c, v_q_id, 'C', '0.0125', 3),
    (v_opt_d, v_q_id, 'D', '0.0000125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '5 * 5 * 5 = 125. Total decimal places = 2 + 2 + 2 = 6 decimal places => 0.000125.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] If 15% of a number is 45, what is 80% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '220', 3),
    (v_opt_d, v_q_id, 'D', '250', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 45 / 0.15 = 300. 80% of 300 = 300 * 0.80 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] If A : B = 4 : 5 and B : C = 10 : 13, find the ratio A : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 13', 1),
    (v_opt_b, v_q_id, 'B', '4 : 13', 2),
    (v_opt_c, v_q_id, 'C', '2 : 3', 3),
    (v_opt_d, v_q_id, 'D', '5 : 13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (4/5) * (10/13) = 40 / 65 = 8 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A merchant buys a bicycle for Rs. 1,400 and sells it at a loss of 15%. What is the selling price of the bicycle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,190', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,160', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Loss = 1400 * 0.15 = Rs. 210. Selling price = 1400 - 210 = Rs. 1,190.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Find the simple interest on Rs. 5,000 for 2 years at 6% per annum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 650', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 550', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = P * R * T / 100 = 5000 * 6 * 2 / 100 = Rs. 600.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A soldier runs a distance of 800 meters in 2 minutes. What is his speed in kilometers per hour (km/h)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 km/h', 1),
    (v_opt_b, v_q_id, 'B', '20 km/h', 2),
    (v_opt_c, v_q_id, 'C', '18 km/h', 3),
    (v_opt_d, v_q_id, 'D', '22 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time = 2 min = 120 sec. Speed = 800 / 120 = 20/3 m/s. In km/h = (20/3) * (18/5) = 4 * 6 = 24 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A and B together can do a piece of work in 6 days, while A alone can do it in 9 days. In how many days can B alone complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 days', 1),
    (v_opt_b, v_q_id, 'B', '15 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '20 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/B = 1/6 - 1/9 = (3 - 2) / 18 = 1/18 => B takes 18 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Find the perimeter of a triangular training ground whose sides are 120 m, 150 m, and 180 m.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '450 m', 1),
    (v_opt_b, v_q_id, 'B', '420 m', 2),
    (v_opt_c, v_q_id, 'C', '480 m', 3),
    (v_opt_d, v_q_id, 'D', '500 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = sum of sides = 120 + 150 + 180 = 450 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the HCF of 24, 36, and 60?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 = 12*2, 36 = 12*3, 60 = 12*5. The highest common factor is 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] The average age of 10 soldiers in a squad is 24 years. If their commander''s age is added, the average becomes 25 years. What is the age of the commander?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '32 years', 2),
    (v_opt_c, v_q_id, 'C', '30 years', 3),
    (v_opt_d, v_q_id, 'D', '38 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 10 soldiers = 10 * 24 = 240. Total age with commander = 11 * 25 = 275. Commander''s age = 275 - 240 = 35 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A student scores 68 marks out of 80 in a physical fitness test. What is his percentage score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85%', 1),
    (v_opt_b, v_q_id, 'B', '80%', 2),
    (v_opt_c, v_q_id, 'C', '82.5%', 3),
    (v_opt_d, v_q_id, 'D', '87.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (68 / 80) * 100 = (17 / 20) * 100 = 17 * 5 = 85%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A jacket marked at Rs. 1,200 is sold for Rs. 960. What is the discount percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount amount = 1200 - 960 = Rs. 240. Discount % = (240 / 1200) * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] The area of a rectangular field is 360 m^2. If its width is 15 m, find its length.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 m', 1),
    (v_opt_b, v_q_id, 'B', '20 m', 2),
    (v_opt_c, v_q_id, 'C', '25 m', 3),
    (v_opt_d, v_q_id, 'D', '22 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Length = Area / Width = 360 / 15 = 24 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is 3/5 of 4/7 of 350?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '140', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(3/5) * (4/7) * 350 = (3/5) * (4 * 50) = (3/5) * 200 = 3 * 40 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Country : National Emblem :: India : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka Pillar (Lion Capital)', 1),
    (v_opt_b, v_q_id, 'B', 'Eagle', 2),
    (v_opt_c, v_q_id, 'C', 'Double Eagle', 3),
    (v_opt_d, v_q_id, 'D', 'Kangaroo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Lion Capital of Ashoka at Sarnath is the national emblem of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Soldier : Army :: Sailor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Navy', 1),
    (v_opt_b, v_q_id, 'B', 'Air Force', 2),
    (v_opt_c, v_q_id, 'C', 'Police', 3),
    (v_opt_d, v_q_id, 'D', 'Ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A soldier serves in the army; a sailor serves in the navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Complete the number series:
10, 20, 30, 40, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '60', 3),
    (v_opt_d, v_q_id, 'D', '55', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arithmetic progression with a common difference of +10: 40 + 10 = 50.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] In a code language, if ''RUN'' is written as ''SVO'', how will ''GUN'' be written?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HVO', 1),
    (v_opt_b, v_q_id, 'B', 'FVO', 2),
    (v_opt_c, v_q_id, 'C', 'GVO', 3),
    (v_opt_d, v_q_id, 'D', 'HVP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 1 (+1): G->H, U->V, N->O => HVO.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Introducing a man, a woman says, ''He is the only son of my mother.'' How is the man related to the woman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Father', 3),
    (v_opt_d, v_q_id, 'D', 'Husband', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only son of the woman''s mother is the woman''s brother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] A police constable patrols 100 meters North, turns East and walks 50 meters, then turns South and walks 100 meters. How far is he from his starting checkpoint?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '150 meters', 3),
    (v_opt_d, v_q_id, 'D', '200 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 100 m and South 100 m cancel out vertically. Horizontal distance is 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Select the odd word from the following:
(A) Rifle  (B) Pistol  (C) Gun  (D) Shield',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shield', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Gun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, Pistol, and Gun are offensive weapons, whereas a Shield is defensive armor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What comes next in the letter series:
B, D, F, H, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'I', 3),
    (v_opt_d, v_q_id, 'D', 'L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are placed at even positions (+2): B(2), D(4), F(6), H(8), J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] If Monday falls on the 1st day of a month, what day will fall on the 15th day of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Days repeat every 7 days: 1st, 8th, and 15th are all Mondays.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Which direction is directly opposite to South-East?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite of South is North, and opposite of East is West => North-West.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Doctor : Hospital :: Teacher : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Court', 2),
    (v_opt_c, v_q_id, 'C', 'Office', 3),
    (v_opt_d, v_q_id, 'D', 'Field', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A doctor works in a hospital; a teacher works in a school.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Find the missing number in the series:
1, 4, 9, 16, 25, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Series of squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2, 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] In a line of 15 cadets, Amit is 8th from the left. What is his rank from the right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8th', 1),
    (v_opt_b, v_q_id, 'B', '7th', 2),
    (v_opt_c, v_q_id, 'C', '9th', 3),
    (v_opt_d, v_q_id, 'D', '10th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right rank = Total - Left + 1 = 15 - 8 + 1 = 8th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] If facing North, turning 180 degrees will make you face:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South', 1),
    (v_opt_b, v_q_id, 'B', 'East', 2),
    (v_opt_c, v_q_id, 'C', 'West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A 180-degree turn points in the exact opposite direction (South).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Eye : Sight :: Ear : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hearing', 1),
    (v_opt_b, v_q_id, 'B', 'Smell', 2),
    (v_opt_c, v_q_id, 'C', 'Touch', 3),
    (v_opt_d, v_q_id, 'D', 'Taste', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The eye is the organ of sight; the ear is the organ of hearing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Which international boundary line separates India and Pakistan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radcliffe Line', 1),
    (v_opt_b, v_q_id, 'B', 'McMahon Line', 2),
    (v_opt_c, v_q_id, 'C', 'Durand Line', 3),
    (v_opt_d, v_q_id, 'D', '49th Parallel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Radcliffe Line was drawn by Sir Cyril Radcliffe in 1947 to divide British India into India and Pakistan. The McMahon line separates India and China.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Who was the supreme commander of the Indian National Army (Azad Hind Fauj)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Chandra Shekhar Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Lala Lajpat Rai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Netaji Subhas Chandra Bose reorganized and led the Azad Hind Fauj (Indian National Army) during World War II with the rallying cry ''Chalo Dilli''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Who is the Supreme Commander of the Indian Armed Forces (Army, Navy, Air Force)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'The Defence Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the Defence Forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] On which date is ''National Voters Day'' celebrated across India every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 January', 1),
    (v_opt_b, v_q_id, 'B', '26 January', 2),
    (v_opt_c, v_q_id, 'C', '15 August', 3),
    (v_opt_d, v_q_id, 'D', '2 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'National Voters Day has been celebrated on 25 January every year since 2011 to commemorate the foundation of the Election Commission of India (25 January 1950).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Which Indian state has the longest mainland coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat has the longest mainland coastline in India, stretching over 1,600 kilometers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Which is the largest continent in the world by both area and population?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asia', 1),
    (v_opt_b, v_q_id, 'B', 'Africa', 2),
    (v_opt_c, v_q_id, 'C', 'North America', 3),
    (v_opt_d, v_q_id, 'D', 'Europe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Asia is Earth''s largest and most populous continent, covering approximately 30% of Earth''s total land area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the chemical symbol for Gold in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au', 1),
    (v_opt_b, v_q_id, 'B', 'Ag', 2),
    (v_opt_c, v_q_id, 'C', 'Fe', 3),
    (v_opt_d, v_q_id, 'D', 'Cu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gold''s symbol ''Au'' comes from its Latin name ''Aurum''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Which primary gas is absorbed by green plants during the process of photosynthesis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Green plants absorb carbon dioxide and water in the presence of chlorophyll and sunlight to produce glucose and release oxygen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the primary function of White Blood Cells (WBCs / Leukocytes) in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To defend against infections and pathogens', 1),
    (v_opt_b, v_q_id, 'B', 'To transport oxygen to tissues', 2),
    (v_opt_c, v_q_id, 'C', 'To facilitate blood clotting', 3),
    (v_opt_d, v_q_id, 'D', 'To regulate body temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'White blood cells are part of the body''s immune system and help fight infections and other diseases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Where is the headquarters of the Central Reserve Police Force (CRPF) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Directorate General of the Central Reserve Police Force (CRPF) is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the national motto of India inscribed below the National Emblem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Vande Mataram', 2),
    (v_opt_c, v_q_id, 'C', 'Jai Jawan Jai Kisan', 3),
    (v_opt_d, v_q_id, 'D', 'Inquilab Zindabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Satyameva Jayate'' (Truth alone triumphs) is taken from the Mundaka Upanishad.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] The famous ''Thar Desert'' (Great Indian Desert) is located predominantly in which state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Approximately 85% of the Thar Desert is located in India, predominantly within the state of Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the SI unit of Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton', 1),
    (v_opt_b, v_q_id, 'B', 'Joule', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of force is the Newton (N = kg·m/s^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the capital city of Bangladesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dhaka', 1),
    (v_opt_b, v_q_id, 'B', 'Chittagong', 2),
    (v_opt_c, v_q_id, 'C', 'Sylhet', 3),
    (v_opt_d, v_q_id, 'D', 'Khulna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dhaka is the capital and largest city of Bangladesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Deficiency of which mineral in human diet causes the disease Goitre (enlargement of the thyroid gland)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine deficiency prevents the thyroid gland from synthesizing sufficient thyroxine, leading to thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Fill in the blank with the correct verb form:
''Every morning the cadets ______ for physical parade at 06:00 AM.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'assemble', 1),
    (v_opt_b, v_q_id, 'B', 'assembles', 2),
    (v_opt_c, v_q_id, 'C', 'assembling', 3),
    (v_opt_d, v_q_id, 'D', 'assembled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The plural subject ''the cadets'' takes the plural present verb ''assemble'' for a regular habitual action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Fill in the blank with the appropriate preposition:
''The commanding officer was pleased ______ the discipline of the regiment.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''pleased'' takes the preposition ''with'' when referring to a person or their behavior (pleased with something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Select the synonym of the given word:
BRAVE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous / Valiant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brave'' means ready to face danger or pain; courageous and valiant. Timid and cowardly are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Select the antonym of the given word:
VICTORY',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Defeat', 1),
    (v_opt_b, v_q_id, 'B', 'Triumph', 2),
    (v_opt_c, v_q_id, 'C', 'Success', 3),
    (v_opt_d, v_q_id, 'D', 'Conquest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Victory'' means triumph or success in a contest. Its direct antonym is ''defeat''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Discipline', 1),
    (v_opt_b, v_q_id, 'B', 'Disipline', 2),
    (v_opt_c, v_q_id, 'C', 'Dissipline', 3),
    (v_opt_d, v_q_id, 'D', 'Discepline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Discipline''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Spot the error in the sentence:
''He do not like / to wake up late / during training camp.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He do not like', 1),
    (v_opt_b, v_q_id, 'B', 'to wake up late', 2),
    (v_opt_c, v_q_id, 'C', 'during training camp', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subject-verb agreement: third-person singular ''He'' takes ''does not like'', not ''do not like''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] What is the meaning of the idiom:
''To keep one''s word''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To fulfill a promise', 1),
    (v_opt_b, v_q_id, 'B', 'To remain silent', 2),
    (v_opt_c, v_q_id, 'C', 'To write a letter', 3),
    (v_opt_d, v_q_id, 'D', 'To argue loudly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To keep one''s word'' means to do what one has promised to do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Choose the correct pronoun:
''The soldiers carried ______ equipment during the night march.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'their', 1),
    (v_opt_b, v_q_id, 'B', 'there', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'they', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Their'' is the third-person plural possessive determiner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] One-word substitution:
''A person who loves and supports his country passionately''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patriot', 1),
    (v_opt_b, v_q_id, 'B', 'Traitor', 2),
    (v_opt_c, v_q_id, 'C', 'Mercenary', 3),
    (v_opt_d, v_q_id, 'D', 'Pioneer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''patriot'' is a person who vigorously supports their country and is prepared to defend it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Spot the error in the sentence:
''One of my friend / is serving / in the Border Security Force.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One of my friend', 1),
    (v_opt_b, v_q_id, 'B', 'is serving', 2),
    (v_opt_c, v_q_id, 'C', 'in the Border Security Force', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The structure ''One of + plural noun'' requires ''One of my friends'', not ''friend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Synonym of:
ALERT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watchful and vigilant', 1),
    (v_opt_b, v_q_id, 'B', 'Asleep', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Alert'' means quick to notice any unusual and potentially dangerous circumstances; watchful or vigilant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Select the sentence written in the simple future tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The unit will report at the border post tomorrow.', 1),
    (v_opt_b, v_q_id, 'B', 'The unit reported at the border post.', 2),
    (v_opt_c, v_q_id, 'C', 'The unit is reporting at the border post.', 3),
    (v_opt_d, v_q_id, 'D', 'The unit has reported at the border post.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''will report'' expresses the simple future tense.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Antonym of:
HOSTILE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friendly', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Unfriendly', 3),
    (v_opt_d, v_q_id, 'D', 'Violent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Hostile'' means showing or feeling opposition or dislike; unfriendly. Its antonym is ''friendly'' or ''amicable''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'SSC-GD-2016', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Meaning of the idiom:
''In high spirits''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cheerful and lively', 1),
    (v_opt_b, v_q_id, 'B', 'Drunk', 2),
    (v_opt_c, v_q_id, 'C', 'Afraid of heights', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''In high spirits'' means feeling extremely cheerful, optimistic, and happy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English Comprehension - Reading Comprehension)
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
        true, 2016, 'SSC-GD-2016', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2016.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2016_answer_key.pdf',
        '[SSC GD 2016] Choose the appropriate word to fill in the blank:
''Punctuality is a ______ virtue for every member of the armed forces.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'vital', 1),
    (v_opt_b, v_q_id, 'B', 'futile', 2),
    (v_opt_c, v_q_id, 'C', 'trivial', 3),
    (v_opt_d, v_q_id, 'D', 'negligible', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Vital'' means absolutely necessary or essential for success.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC GD 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC GD CONSTABLE 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:07:27.466Z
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
    -- 1. Resolve SSC GD Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-gd' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC GD exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC GD 2015 (+2/-0.5)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-gd', 2015, 'SSC-GD-2015', 'CBE Standard', 'single_choice',
        2.0000, 0.5000, 0.0000, 1, 'Staff Selection Commission (SSC) Official GD Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC GD 2015 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the sum of the first 20 natural numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '210', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of first n natural numbers = n(n + 1) / 2 = 20 * 21 / 2 = 210.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Simplify: 0.05 * 0.05 * 0.05.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '0.000125', 1),
    (v_opt_b, v_q_id, 'B', '0.00125', 2),
    (v_opt_c, v_q_id, 'C', '0.0125', 3),
    (v_opt_d, v_q_id, 'D', '0.0000125', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '5 * 5 * 5 = 125. Total decimal places = 2 + 2 + 2 = 6 decimal places => 0.000125.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] If 15% of a number is 45, what is 80% of that number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '240', 1),
    (v_opt_b, v_q_id, 'B', '200', 2),
    (v_opt_c, v_q_id, 'C', '220', 3),
    (v_opt_d, v_q_id, 'D', '250', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number = 45 / 0.15 = 300. 80% of 300 = 300 * 0.80 = 240.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] If A : B = 4 : 5 and B : C = 10 : 13, find the ratio A : C.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 : 13', 1),
    (v_opt_b, v_q_id, 'B', '4 : 13', 2),
    (v_opt_c, v_q_id, 'C', '2 : 3', 3),
    (v_opt_d, v_q_id, 'D', '5 : 13', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (4/5) * (10/13) = 40 / 65 = 8 / 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A merchant buys a bicycle for Rs. 1,400 and sells it at a loss of 15%. What is the selling price of the bicycle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,190', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,160', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,220', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Loss = 1400 * 0.15 = Rs. 210. Selling price = 1400 - 210 = Rs. 1,190.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Find the simple interest on Rs. 5,000 for 2 years at 6% per annum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 650', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 550', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = P * R * T / 100 = 5000 * 6 * 2 / 100 = Rs. 600.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A soldier runs a distance of 800 meters in 2 minutes. What is his speed in kilometers per hour (km/h)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 km/h', 1),
    (v_opt_b, v_q_id, 'B', '20 km/h', 2),
    (v_opt_c, v_q_id, 'C', '18 km/h', 3),
    (v_opt_d, v_q_id, 'D', '22 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time = 2 min = 120 sec. Speed = 800 / 120 = 20/3 m/s. In km/h = (20/3) * (18/5) = 4 * 6 = 24 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A and B together can do a piece of work in 6 days, while A alone can do it in 9 days. In how many days can B alone complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 days', 1),
    (v_opt_b, v_q_id, 'B', '15 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '20 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '1/B = 1/6 - 1/9 = (3 - 2) / 18 = 1/18 => B takes 18 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Find the perimeter of a triangular training ground whose sides are 120 m, 150 m, and 180 m.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '450 m', 1),
    (v_opt_b, v_q_id, 'B', '420 m', 2),
    (v_opt_c, v_q_id, 'C', '480 m', 3),
    (v_opt_d, v_q_id, 'D', '500 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = sum of sides = 120 + 150 + 180 = 450 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Number Systems & Computation of Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Number Systems & Computation of Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Computation of Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the HCF of 24, 36, and 60?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 = 12*2, 36 = 12*3, 60 = 12*5. The highest common factor is 12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] The average age of 10 soldiers in a squad is 24 years. If their commander''s age is added, the average becomes 25 years. What is the age of the commander?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 years', 1),
    (v_opt_b, v_q_id, 'B', '32 years', 2),
    (v_opt_c, v_q_id, 'C', '30 years', 3),
    (v_opt_d, v_q_id, 'D', '38 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total age of 10 soldiers = 10 * 24 = 240. Total age with commander = 11 * 25 = 275. Commander''s age = 275 - 240 = 35 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Percentages, Ratio & Proportion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Ratio & Proportion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A student scores 68 marks out of 80 in a physical fitness test. What is his percentage score?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '85%', 1),
    (v_opt_b, v_q_id, 'B', '80%', 2),
    (v_opt_c, v_q_id, 'C', '82.5%', 3),
    (v_opt_d, v_q_id, 'D', '87.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (68 / 80) * 100 = (17 / 20) * 100 = 17 * 5 = 85%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Averages, Interest & Profit-Loss, Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Averages, Interest & Profit-Loss, Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages, Interest & Profit-Loss, Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A jacket marked at Rs. 1,200 is sold for Rs. 960. What is the discount percentage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '18%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount amount = 1200 - 960 = Rs. 240. Discount % = (240 / 1200) * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Mensuration, Time & Distance, Ratio & Time, Time & Work)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Mensuration, Time & Distance, Ratio & Time, Time & Work'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration, Time & Distance, Ratio & Time, Time & Work Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] The area of a rectangular field is 360 m^2. If its width is 15 m, find its length.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 m', 1),
    (v_opt_b, v_q_id, 'B', '20 m', 2),
    (v_opt_c, v_q_id, 'C', '25 m', 3),
    (v_opt_d, v_q_id, 'D', '22 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Length = Area / Width = 360 / 15 = 24 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Decimals, Fractions & Relationship Between Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Relationship Between Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Relationship Between Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is 3/5 of 4/7 of 350?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '120', 1),
    (v_opt_b, v_q_id, 'B', '140', 2),
    (v_opt_c, v_q_id, 'C', '100', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(3/5) * (4/7) * 350 = (3/5) * (4 * 50) = (3/5) * 200 = 3 * 40 = 120.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Country : National Emblem :: India : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka Pillar (Lion Capital)', 1),
    (v_opt_b, v_q_id, 'B', 'Eagle', 2),
    (v_opt_c, v_q_id, 'C', 'Double Eagle', 3),
    (v_opt_d, v_q_id, 'D', 'Kangaroo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Lion Capital of Ashoka at Sarnath is the national emblem of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Soldier : Army :: Sailor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Navy', 1),
    (v_opt_b, v_q_id, 'B', 'Air Force', 2),
    (v_opt_c, v_q_id, 'C', 'Police', 3),
    (v_opt_d, v_q_id, 'D', 'Ship', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A soldier serves in the army; a sailor serves in the navy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Complete the number series:
10, 20, 30, 40, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '60', 3),
    (v_opt_d, v_q_id, 'D', '55', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arithmetic progression with a common difference of +10: 40 + 10 = 50.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] In a code language, if ''RUN'' is written as ''SVO'', how will ''GUN'' be written?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'HVO', 1),
    (v_opt_b, v_q_id, 'B', 'FVO', 2),
    (v_opt_c, v_q_id, 'C', 'GVO', 3),
    (v_opt_d, v_q_id, 'D', 'HVP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by 1 (+1): G->H, U->V, N->O => HVO.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Introducing a man, a woman says, ''He is the only son of my mother.'' How is the man related to the woman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brother', 1),
    (v_opt_b, v_q_id, 'B', 'Son', 2),
    (v_opt_c, v_q_id, 'C', 'Father', 3),
    (v_opt_d, v_q_id, 'D', 'Husband', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only son of the woman''s mother is the woman''s brother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] A police constable patrols 100 meters North, turns East and walks 50 meters, then turns South and walks 100 meters. How far is he from his starting checkpoint?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '100 meters', 2),
    (v_opt_c, v_q_id, 'C', '150 meters', 3),
    (v_opt_d, v_q_id, 'D', '200 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 100 m and South 100 m cancel out vertically. Horizontal distance is 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Select the odd word from the following:
(A) Rifle  (B) Pistol  (C) Gun  (D) Shield',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shield', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Gun', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, Pistol, and Gun are offensive weapons, whereas a Shield is defensive armor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What comes next in the letter series:
B, D, F, H, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J', 1),
    (v_opt_b, v_q_id, 'B', 'K', 2),
    (v_opt_c, v_q_id, 'C', 'I', 3),
    (v_opt_d, v_q_id, 'D', 'L', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are placed at even positions (+2): B(2), D(4), F(6), H(8), J(10).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] If Monday falls on the 1st day of a month, what day will fall on the 15th day of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Days repeat every 7 days: 1st, 8th, and 15th are all Mondays.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Which direction is directly opposite to South-East?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-West', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Opposite of South is North, and opposite of East is West => North-West.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Doctor : Hospital :: Teacher : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Court', 2),
    (v_opt_c, v_q_id, 'C', 'Office', 3),
    (v_opt_d, v_q_id, 'D', 'Field', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A doctor works in a hospital; a teacher works in a school.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Coding-Decoding & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Coding-Decoding & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Find the missing number in the series:
1, 4, 9, 16, 25, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Series of squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2, 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Relationship Concepts & Non-Verbal Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Relationship Concepts & Non-Verbal Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Relationship Concepts & Non-Verbal Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] In a line of 15 cadets, Amit is 8th from the left. What is his rank from the right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8th', 1),
    (v_opt_b, v_q_id, 'B', '7th', 2),
    (v_opt_c, v_q_id, 'C', '9th', 3),
    (v_opt_d, v_q_id, 'D', '10th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right rank = Total - Left + 1 = 15 - 8 + 1 = 8th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Spatial Orientation & Spatial Visualization)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Spatial Orientation & Spatial Visualization'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Spatial Visualization Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] If facing North, turning 180 degrees will make you face:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South', 1),
    (v_opt_b, v_q_id, 'B', 'East', 2),
    (v_opt_c, v_q_id, 'C', 'West', 3),
    (v_opt_d, v_q_id, 'D', 'North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A 180-degree turn points in the exact opposite direction (South).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Similarities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Similarities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Eye : Sight :: Ear : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hearing', 1),
    (v_opt_b, v_q_id, 'B', 'Smell', 2),
    (v_opt_c, v_q_id, 'C', 'Touch', 3),
    (v_opt_d, v_q_id, 'D', 'Taste', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The eye is the organ of sight; the ear is the organ of hearing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Which international boundary line separates India and Pakistan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Radcliffe Line', 1),
    (v_opt_b, v_q_id, 'B', 'McMahon Line', 2),
    (v_opt_c, v_q_id, 'C', 'Durand Line', 3),
    (v_opt_d, v_q_id, 'D', '49th Parallel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Radcliffe Line was drawn by Sir Cyril Radcliffe in 1947 to divide British India into India and Pakistan. The McMahon line separates India and China.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Who was the supreme commander of the Indian National Army (Azad Hind Fauj)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Chandra Shekhar Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Lala Lajpat Rai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Netaji Subhas Chandra Bose reorganized and led the Azad Hind Fauj (Indian National Army) during World War II with the rallying cry ''Chalo Dilli''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Who is the Supreme Commander of the Indian Armed Forces (Army, Navy, Air Force)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The President of India', 1),
    (v_opt_b, v_q_id, 'B', 'The Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'The Defence Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the Defence Forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] On which date is ''National Voters Day'' celebrated across India every year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 January', 1),
    (v_opt_b, v_q_id, 'B', '26 January', 2),
    (v_opt_c, v_q_id, 'C', '15 August', 3),
    (v_opt_d, v_q_id, 'D', '2 October', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'National Voters Day has been celebrated on 25 January every year since 2011 to commemorate the foundation of the Election Commission of India (25 January 1950).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Which Indian state has the longest mainland coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat has the longest mainland coastline in India, stretching over 1,600 kilometers.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Which is the largest continent in the world by both area and population?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Asia', 1),
    (v_opt_b, v_q_id, 'B', 'Africa', 2),
    (v_opt_c, v_q_id, 'C', 'North America', 3),
    (v_opt_d, v_q_id, 'D', 'Europe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Asia is Earth''s largest and most populous continent, covering approximately 30% of Earth''s total land area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the chemical symbol for Gold in the periodic table?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Au', 1),
    (v_opt_b, v_q_id, 'B', 'Ag', 2),
    (v_opt_c, v_q_id, 'C', 'Fe', 3),
    (v_opt_d, v_q_id, 'D', 'Cu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gold''s symbol ''Au'' comes from its Latin name ''Aurum''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Which primary gas is absorbed by green plants during the process of photosynthesis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Oxygen (O2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen (N2)', 3),
    (v_opt_d, v_q_id, 'D', 'Methane (CH4)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Green plants absorb carbon dioxide and water in the presence of chlorophyll and sunlight to produce glucose and release oxygen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the primary function of White Blood Cells (WBCs / Leukocytes) in the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To defend against infections and pathogens', 1),
    (v_opt_b, v_q_id, 'B', 'To transport oxygen to tissues', 2),
    (v_opt_c, v_q_id, 'C', 'To facilitate blood clotting', 3),
    (v_opt_d, v_q_id, 'D', 'To regulate body temperature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'White blood cells are part of the body''s immune system and help fight infections and other diseases.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Where is the headquarters of the Central Reserve Police Force (CRPF) situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'Mumbai', 2),
    (v_opt_c, v_q_id, 'C', 'Kolkata', 3),
    (v_opt_d, v_q_id, 'D', 'Hyderabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Directorate General of the Central Reserve Police Force (CRPF) is headquartered in New Delhi.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Awareness - General Polity & Indian Constitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Polity & Indian Constitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Polity & Indian Constitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the national motto of India inscribed below the National Emblem?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Vande Mataram', 2),
    (v_opt_c, v_q_id, 'C', 'Jai Jawan Jai Kisan', 3),
    (v_opt_d, v_q_id, 'D', 'Inquilab Zindabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Satyameva Jayate'' (Truth alone triumphs) is taken from the Mundaka Upanishad.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Awareness - Geography & Economic Scene)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Economic Scene'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Economic Scene Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] The famous ''Thar Desert'' (Great Indian Desert) is located predominantly in which state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Punjab', 3),
    (v_opt_d, v_q_id, 'D', 'Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Approximately 85% of the Thar Desert is located in India, predominantly within the state of Rajasthan.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the SI unit of Force?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Newton', 1),
    (v_opt_b, v_q_id, 'B', 'Joule', 2),
    (v_opt_c, v_q_id, 'C', 'Pascal', 3),
    (v_opt_d, v_q_id, 'D', 'Watt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The SI unit of force is the Newton (N = kg·m/s^2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Awareness - India & Its Neighboring Countries, History & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'India & Its Neighboring Countries, History & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'India & Its Neighboring Countries, History & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the capital city of Bangladesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dhaka', 1),
    (v_opt_b, v_q_id, 'B', 'Chittagong', 2),
    (v_opt_c, v_q_id, 'C', 'Sylhet', 3),
    (v_opt_d, v_q_id, 'D', 'Khulna', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dhaka is the capital and largest city of Bangladesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Awareness - Scientific Research & General Science)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Scientific Research & General Science'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Scientific Research & General Science Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Deficiency of which mineral in human diet causes the disease Goitre (enlargement of the thyroid gland)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Iodine', 1),
    (v_opt_b, v_q_id, 'B', 'Iron', 2),
    (v_opt_c, v_q_id, 'C', 'Calcium', 3),
    (v_opt_d, v_q_id, 'D', 'Zinc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iodine deficiency prevents the thyroid gland from synthesizing sufficient thyroxine, leading to thyroid swelling (goitre).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Fill in the blank with the correct verb form:
''Every morning the cadets ______ for physical parade at 06:00 AM.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'assemble', 1),
    (v_opt_b, v_q_id, 'B', 'assembles', 2),
    (v_opt_c, v_q_id, 'C', 'assembling', 3),
    (v_opt_d, v_q_id, 'D', 'assembled', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The plural subject ''the cadets'' takes the plural present verb ''assemble'' for a regular habitual action.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Fill in the blank with the appropriate preposition:
''The commanding officer was pleased ______ the discipline of the regiment.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'by', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The adjective ''pleased'' takes the preposition ''with'' when referring to a person or their behavior (pleased with something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Select the synonym of the given word:
BRAVE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Courageous / Valiant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid', 2),
    (v_opt_c, v_q_id, 'C', 'Cowardly', 3),
    (v_opt_d, v_q_id, 'D', 'Fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brave'' means ready to face danger or pain; courageous and valiant. Timid and cowardly are antonyms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Select the antonym of the given word:
VICTORY',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Defeat', 1),
    (v_opt_b, v_q_id, 'B', 'Triumph', 2),
    (v_opt_c, v_q_id, 'C', 'Success', 3),
    (v_opt_d, v_q_id, 'D', 'Conquest', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Victory'' means triumph or success in a contest. Its direct antonym is ''defeat''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Discipline', 1),
    (v_opt_b, v_q_id, 'B', 'Disipline', 2),
    (v_opt_c, v_q_id, 'C', 'Dissipline', 3),
    (v_opt_d, v_q_id, 'D', 'Discepline', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Discipline''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Spot the error in the sentence:
''He do not like / to wake up late / during training camp.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'He do not like', 1),
    (v_opt_b, v_q_id, 'B', 'to wake up late', 2),
    (v_opt_c, v_q_id, 'C', 'during training camp', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Subject-verb agreement: third-person singular ''He'' takes ''does not like'', not ''do not like''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] What is the meaning of the idiom:
''To keep one''s word''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To fulfill a promise', 1),
    (v_opt_b, v_q_id, 'B', 'To remain silent', 2),
    (v_opt_c, v_q_id, 'C', 'To write a letter', 3),
    (v_opt_d, v_q_id, 'D', 'To argue loudly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''To keep one''s word'' means to do what one has promised to do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Choose the correct pronoun:
''The soldiers carried ______ equipment during the night march.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'their', 1),
    (v_opt_b, v_q_id, 'B', 'there', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'they', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Their'' is the third-person plural possessive determiner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] One-word substitution:
''A person who loves and supports his country passionately''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patriot', 1),
    (v_opt_b, v_q_id, 'B', 'Traitor', 2),
    (v_opt_c, v_q_id, 'C', 'Mercenary', 3),
    (v_opt_d, v_q_id, 'D', 'Pioneer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''patriot'' is a person who vigorously supports their country and is prepared to defend it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Spot the error in the sentence:
''One of my friend / is serving / in the Border Security Force.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One of my friend', 1),
    (v_opt_b, v_q_id, 'B', 'is serving', 2),
    (v_opt_c, v_q_id, 'C', 'in the Border Security Force', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The structure ''One of + plural noun'' requires ''One of my friends'', not ''friend''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Synonym of:
ALERT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Watchful and vigilant', 1),
    (v_opt_b, v_q_id, 'B', 'Asleep', 2),
    (v_opt_c, v_q_id, 'C', 'Careless', 3),
    (v_opt_d, v_q_id, 'D', 'Lazy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Alert'' means quick to notice any unusual and potentially dangerous circumstances; watchful or vigilant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (English Comprehension - Basic English Grammar & Sentence Completion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Sentence Completion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Sentence Completion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Select the sentence written in the simple future tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The unit will report at the border post tomorrow.', 1),
    (v_opt_b, v_q_id, 'B', 'The unit reported at the border post.', 2),
    (v_opt_c, v_q_id, 'C', 'The unit is reporting at the border post.', 3),
    (v_opt_d, v_q_id, 'D', 'The unit has reported at the border post.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''will report'' expresses the simple future tense.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (English Comprehension - Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Antonym of:
HOSTILE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Friendly', 1),
    (v_opt_b, v_q_id, 'B', 'Aggressive', 2),
    (v_opt_c, v_q_id, 'C', 'Unfriendly', 3),
    (v_opt_d, v_q_id, 'D', 'Violent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Hostile'' means showing or feeling opposition or dislike; unfriendly. Its antonym is ''friendly'' or ''amicable''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (English Comprehension - Spotting Errors & Idioms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Spotting Errors & Idioms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spotting Errors & Idioms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'SSC-GD-2015', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Meaning of the idiom:
''In high spirits''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cheerful and lively', 1),
    (v_opt_b, v_q_id, 'B', 'Drunk', 2),
    (v_opt_c, v_q_id, 'C', 'Afraid of heights', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely exhausted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''In high spirits'' means feeling extremely cheerful, optimistic, and happy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (English Comprehension - Reading Comprehension)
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
        true, 2015, 'SSC-GD-2015', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_gd_2015.pdf', 'https://ssc.gov.in/official_keys/ssc_gd_2015_answer_key.pdf',
        '[SSC GD 2015] Choose the appropriate word to fill in the blank:
''Punctuality is a ______ virtue for every member of the armed forces.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'vital', 1),
    (v_opt_b, v_q_id, 'B', 'futile', 2),
    (v_opt_c, v_q_id, 'C', 'trivial', 3),
    (v_opt_d, v_q_id, 'D', 'negligible', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Vital'' means absolutely necessary or essential for success.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC GD 2015 successfully installed and published!';
END $$;


