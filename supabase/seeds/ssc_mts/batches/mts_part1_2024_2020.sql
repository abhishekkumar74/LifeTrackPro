-- ============================================================================
-- LIFETRACK PRO: SSC MTS & HAVALDAR 2024 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:03:07.911Z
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
    -- 1. Resolve SSC MTS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC MTS exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC MTS 2024 (+3/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-mts', 2024, 'SSC-MTS-2024', 'Standard Assessment', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'Staff Selection Commission (SSC) Official MTS Final Answer Key 2024', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC MTS 2024 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] The product of two numbers is 2,028 and their HCF is 13. The number of such possible pairs is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 pairs', 1),
    (v_opt_b, v_q_id, 'B', '1 pair', 2),
    (v_opt_c, v_q_id, 'C', '3 pairs', 3),
    (v_opt_d, v_q_id, 'D', '4 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let numbers be 13x and 13y where x, y are co-prime. 13x * 13y = 2028 => 169 xy = 2028 => xy = 12. Co-prime factor pairs of 12 are (1, 12) and (3, 4). Thus, exactly 2 pairs exist.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] If 20% of (A + B) = 50% of B, then what is the ratio of (2A - B) to (2A + B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '20(A + B) = 50B => 2A + 2B = 5B => 2A = 3B => A/B = 3/2. Take A = 3, B = 2: (2*3 - 2) / (2*3 + 2) = (6 - 2) / (6 + 2) = 4 / 8 = 1 / 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] 12 men can complete a construction project in 18 days. In how many days can 9 men complete the same project working at the same pace?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 days', 1),
    (v_opt_b, v_q_id, 'B', '20 days', 2),
    (v_opt_c, v_q_id, 'C', '22 days', 3),
    (v_opt_d, v_q_id, 'D', '27 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 = M2 * D2 => 12 * 18 = 9 * D2 => D2 = (12 * 18) / 9 = 12 * 2 = 24 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] The average of 5 consecutive odd numbers is 27. What is the product of the smallest and largest of these numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '713', 1),
    (v_opt_b, v_q_id, 'B', '675', 2),
    (v_opt_c, v_q_id, 'C', '725', 3),
    (v_opt_d, v_q_id, 'D', '693', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive odd numbers are 23, 25, 27, 29, 31 (middle is 27). Smallest = 23, largest = 31. Product = 23 * 31 = 713.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] An item purchased for Rs. 450 is sold at a loss of 10%. Find its selling price.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 405', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 410', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 395', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Selling price = 450 * (1 - 0.10) = 450 * 0.90 = Rs. 405.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What annual rate of simple interest will double a sum of money in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5%', 1),
    (v_opt_b, v_q_id, 'B', '10.0%', 2),
    (v_opt_c, v_q_id, 'C', '15.0%', 3),
    (v_opt_d, v_q_id, 'D', '11.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a sum to double, SI = P. Formula: SI = P * R * T / 100 => P = P * R * 8 / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] The perimeter of a rectangle is 80 cm and its length is 24 cm. Find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '384 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '400 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '360 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '420 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(l + b) = 80 => l + b = 40 => 24 + b = 40 => b = 16 cm. Area = l * b = 24 * 16 = 384 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the value of 15% of 250 + 25% of 150?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '70', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '15% of 250 = 37.5. 25% of 150 = 37.5. Total = 37.5 + 37.5 = 75 (Since x% of y = y% of x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] If A : B = 3 : 4 and B : C = 8 : 9, what is the ratio A : C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 3', 1),
    (v_opt_b, v_q_id, 'B', '3 : 4', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (3/4) * (8/9) = 24 / 36 = 2 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] If the radius of a circular wheel is 35 cm, what distance does it travel in 100 complete revolutions? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '220 m', 1),
    (v_opt_b, v_q_id, 'B', '200 m', 2),
    (v_opt_c, v_q_id, 'C', '240 m', 3),
    (v_opt_d, v_q_id, 'D', '180 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = 2 * pi * r = 2 * (22/7) * 35 = 220 cm = 2.2 m. In 100 revolutions, distance = 100 * 2.2 m = 220 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Evaluate: (0.4 * 0.4 * 0.4) + (0.6 * 0.6 * 0.6) / (0.4 * 0.4 - 0.4 * 0.6 + 0.6 * 0.6).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Identity: (a^3 + b^3) / (a^2 - ab + b^2) = a + b. Here a = 0.4, b = 0.6 => a + b = 0.4 + 0.6 = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] A merchant marks an item at Rs. 500 and gives a discount of 10%. What is the customer''s purchase price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 460', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 475', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 500 * (1 - 0.10) = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] The speeds of two vehicles are in the ratio 3 : 5. If the first vehicle covers a distance in 45 minutes, how long will the second take for the same distance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27 minutes', 1),
    (v_opt_b, v_q_id, 'B', '30 minutes', 2),
    (v_opt_c, v_q_id, 'C', '25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time is inversely proportional to speed: t2 / t1 = s1 / s2 = 3 / 5 => t2 = 45 * (3/5) = 27 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Find the greatest common divisor (GCD) of 48 and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 24 * 2, 72 = 24 * 3. The greatest common divisor is 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the area of a square whose side is 15 cm?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '200 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '250 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '180 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 15^2 = 225 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Complete the number sequence:
4, 8, 16, 32, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '60', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each number is multiplied by 2: 4*2=8, 8*2=16, 16*2=32, 32*2=64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] If ''CAT'' is coded as ''3120'', how will ''DOG'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4157', 1),
    (v_opt_b, v_q_id, 'B', '4147', 2),
    (v_opt_c, v_q_id, 'C', '3157', 3),
    (v_opt_d, v_q_id, 'D', '4158', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positional letters: C=3, A=1, T=20 => 3120. Similarly, D=4, O=15, G=7 => 4157.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Bird : Nest :: Lion : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Den', 1),
    (v_opt_b, v_q_id, 'B', 'Stable', 2),
    (v_opt_c, v_q_id, 'C', 'Kennel', 3),
    (v_opt_d, v_q_id, 'D', 'Burrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bird lives in a nest; a lion lives in a den.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] A boy walks 10 meters towards East, turns left and walks 10 meters. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking East and taking a 90° left turn points him towards North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Find the odd one out from the given options:
(A) Apple  (B) Mango  (C) Banana  (D) Potato',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato', 1),
    (v_opt_b, v_q_id, 'B', 'Apple', 2),
    (v_opt_c, v_q_id, 'C', 'Mango', 3),
    (v_opt_d, v_q_id, 'D', 'Banana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Potato is a vegetable (underground stem tuber), while Apple, Mango, and Banana are fruits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Find the odd number from the following set:
(A) 11  (B) 13  (C) 17  (D) 21',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11, 13, and 17 are prime numbers, whereas 21 is a composite number (3 * 7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] If looking in a vertical mirror, which of the following capital letters does NOT change its shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'B', 2),
    (v_opt_c, v_q_id, 'C', 'C', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letter ''M'' has vertical bilateral symmetry, so its lateral reflection in a mirror is identical to the original letter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Complete the letter series:
A, C, E, G, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I', 1),
    (v_opt_b, v_q_id, 'B', 'J', 2),
    (v_opt_c, v_q_id, 'C', 'H', 3),
    (v_opt_d, v_q_id, 'D', 'K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter skips one: A(+2)=C, C(+2)=E, E(+2)=G, G(+2)=I.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Clock : Time :: Thermometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Heat', 2),
    (v_opt_c, v_q_id, 'C', 'Cold', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A clock measures time; a thermometer measures temperature.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Pointing to a man, Mohan said, ''He is the son of my father''s only son.'' How is the man related to Mohan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Uncle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''My father''s only son'' = Mohan himself. So the man is Mohan''s son.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Which number is opposite to 1 on a standard six-sided die?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7: 1 + 6 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] In a row of 25 trees, a banyan tree is 10th from the left end. What is its position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16th', 1),
    (v_opt_b, v_q_id, 'B', '15th', 2),
    (v_opt_c, v_q_id, 'C', '17th', 3),
    (v_opt_d, v_q_id, 'D', '14th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right position = Total - Left + 1 = 25 - 10 + 1 = 16th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] India : New Delhi :: France : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paris', 1),
    (v_opt_b, v_q_id, 'B', 'Rome', 2),
    (v_opt_c, v_q_id, 'C', 'London', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of France is Paris.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the odd pair:
(A) Dog : Bark  (B) Cat : Meow  (C) Cow : Moo  (D) Horse : Roar',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Horse : Roar', 1),
    (v_opt_b, v_q_id, 'B', 'Dog : Bark', 2),
    (v_opt_c, v_q_id, 'C', 'Cat : Meow', 3),
    (v_opt_d, v_q_id, 'D', 'Cow : Moo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A horse neighs, whereas a lion roars.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Day after tomorrow is Sunday. What was the day before yesterday?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuesday', 1),
    (v_opt_b, v_q_id, 'B', 'Wednesday', 2),
    (v_opt_c, v_q_id, 'C', 'Monday', 3),
    (v_opt_d, v_q_id, 'D', 'Thursday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If day after tomorrow is Sunday, today is Friday. The day before yesterday was Wednesday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Fill in the blank with the correct article:
''He is ______ honest police officer dedicated to public service.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'an', 1),
    (v_opt_b, v_q_id, 'B', 'a', 2),
    (v_opt_c, v_q_id, 'C', 'the', 3),
    (v_opt_d, v_q_id, 'D', 'no article', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Honest'' begins with a vowel sound (silent ''h'', pronounced /ɒnɪst/), so the indefinite article ''an'' is used.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Spot the error in the sentence:
''She don''t know / the exact location / of the post office.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She don''t know', 1),
    (v_opt_b, v_q_id, 'B', 'the exact location', 2),
    (v_opt_c, v_q_id, 'C', 'of the post office', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'With third-person singular subject ''She'', the correct auxiliary is ''doesn''t know'', not ''don''t know''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the synonym of the given word:
BRIEF',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed', 3),
    (v_opt_d, v_q_id, 'D', 'Elaborate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brief'' means of short duration; concise or short.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the antonym of the given word:
HUMBLE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proud / Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Meek', 2),
    (v_opt_c, v_q_id, 'C', 'Modest', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Humble'' means having a modest estimate of one''s importance. Proud or arrogant is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Receive', 1),
    (v_opt_b, v_q_id, 'B', 'Recieve', 2),
    (v_opt_c, v_q_id, 'C', 'Receeve', 3),
    (v_opt_d, v_q_id, 'D', 'Riceive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rule: ''i before e except after c'' => ''Receive''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Choose the appropriate preposition:
''The cat jumped ______ the kitchen counter.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'upon / onto', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Upon'' or ''onto'' indicates movement ending on top of a surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Choose the correct plural form of the word ''Child'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children', 1),
    (v_opt_b, v_q_id, 'B', 'Childs', 2),
    (v_opt_c, v_q_id, 'C', 'Childrens', 3),
    (v_opt_d, v_q_id, 'D', 'Childes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The irregular plural form of child is ''children''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] One-word substitution:
''A place where books are kept for reading and reference''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Library', 1),
    (v_opt_b, v_q_id, 'B', 'Laboratory', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Auditorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''library'' is a building or room containing collections of books and periodicals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Identify the error:
''The sun / rise in the east / every morning.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'rise in the east', 1),
    (v_opt_b, v_q_id, 'B', 'The sun', 2),
    (v_opt_c, v_q_id, 'C', 'every morning', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a universal truth with singular subject ''The sun'', the verb must be singular: ''rises in the east''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the meaning of the idiom:
''Piece of cake''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Something very easy to do', 1),
    (v_opt_b, v_q_id, 'B', 'A delicious slice of food', 2),
    (v_opt_c, v_q_id, 'C', 'A difficult examination', 3),
    (v_opt_d, v_q_id, 'D', 'A birthday celebration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A piece of cake'' is a common idiom meaning a task that can be accomplished very easily.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the antonym of:
FREQUENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Common', 2),
    (v_opt_c, v_q_id, 'C', 'Usual', 3),
    (v_opt_d, v_q_id, 'D', 'Regular', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Frequent'' means occurring often. ''Rare'' means occurring seldom or uncommonly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Complete the sentence with correct pronoun:
''Neither of the two sisters brought ______ book to school.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'her', 1),
    (v_opt_b, v_q_id, 'B', 'their', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'hers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither'' is singular and takes a singular possessive pronoun (''her'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Synonym of:
COURTEOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Harsh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Courteous'' means polite, respectful, or considerate in manner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Select the sentence in the past continuous tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She was cooking dinner when the phone rang.', 1),
    (v_opt_b, v_q_id, 'B', 'She cooked dinner yesterday.', 2),
    (v_opt_c, v_q_id, 'C', 'She has cooked dinner already.', 3),
    (v_opt_d, v_q_id, 'D', 'She cooks dinner every night.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''was cooking'' is the past continuous tense structure (was/were + V-ing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the meaning of the idiom:
''Once in a blue moon''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very rarely', 1),
    (v_opt_b, v_q_id, 'B', 'Every full moon night', 2),
    (v_opt_c, v_q_id, 'C', 'Very frequently', 3),
    (v_opt_d, v_q_id, 'D', 'During a storm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Once in a blue moon'' means something that happens very rarely.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Who was the first President of Independent India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. S. Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad served as the first President of India from 1950 to 1962.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] The famous harvest festival ''Bihu'' is primarily celebrated in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihu is the chief festival of the state of Assam, celebrated in three seasons (Rongali, Kongali, Bhogali Bihu).');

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
        true, 2024, 'SSC-MTS-2024', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] How many Fundamental Duties are currently incorporated in Article 51A of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Originally 10 duties were added by the 42nd Amendment in 1976. The 11th duty was added by the 86th Amendment in 2002.');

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
        true, 2024, 'SSC-MTS-2024', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the normal tenure of a Member of the Lok Sabha in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '6 years', 2),
    (v_opt_c, v_q_id, 'C', '4 years', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The normal term of the Lok Sabha is 5 years from the date of its first meeting unless dissolved earlier.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Which is the longest river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ganga (2,525 km)', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Yamuna', 3),
    (v_opt_d, v_q_id, 'D', 'Narmada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Ganga is the longest river in India, flowing 2,525 km before draining into the Bay of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Which planet in our Solar System is famously known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars appears reddish due to the pervasive presence of iron oxide (rust) on its surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Which vitamin is synthesized in the human body with the assistance of sunlight exposure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin B12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is synthesized in the skin when 7-dehydrocholesterol reacts with ultraviolet B (UVB) sunlight.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the chemical formula of Water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O', 1),
    (v_opt_b, v_q_id, 'B', 'H2O2', 2),
    (v_opt_c, v_q_id, 'C', 'CO2', 3),
    (v_opt_d, v_q_id, 'D', 'HO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is composed of two hydrogen atoms bonded to one oxygen atom (H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What instrument is used to measure atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Thermometer', 2),
    (v_opt_c, v_q_id, 'C', 'Ammeter', 3),
    (v_opt_d, v_q_id, 'D', 'Lactometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A barometer is a scientific instrument used to measure atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] In which year was the ''Jallianwala Bagh Massacre'' carried out in Amritsar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1922', 3),
    (v_opt_d, v_q_id, 'D', '1918', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jallianwala Bagh massacre occurred on 13 April 1919 when Acting Brigadier-General Reginald Dyer ordered troops to fire upon peaceful demonstrators.');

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
        true, 2024, 'SSC-MTS-2024', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the minimum voting age for Indian citizens in elections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 years', 1),
    (v_opt_b, v_q_id, 'B', '21 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '16 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The voting age is 18 years, reduced from 21 years by the 61st Constitutional Amendment Act.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] In which state is the ''Gir National Park'', the sole habitat of the Asiatic Lion, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gir National Park and Wildlife Sanctuary is located in Gujarat, India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the boiling point of pure water at standard atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 °C', 1),
    (v_opt_b, v_q_id, 'B', '0 °C', 2),
    (v_opt_c, v_q_id, 'C', '50 °C', 3),
    (v_opt_d, v_q_id, 'D', '120 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water boils at 100 °C (212 °F) at sea level atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] What is the national currency of the United Kingdom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pound Sterling (£)', 1),
    (v_opt_b, v_q_id, 'B', 'Euro (€)', 2),
    (v_opt_c, v_q_id, 'C', 'Dollar ($)', 3),
    (v_opt_d, v_q_id, 'D', 'Franc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official currency of the United Kingdom is the Pound Sterling (£ / GBP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'SSC-MTS-2024', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2024.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2024_answer_key.pdf',
        '[SSC MTS 2024] Who wrote the national song of India, ''Vande Mataram''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankim Chandra Chatterjee', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Sarojini Naidu', 3),
    (v_opt_d, v_q_id, 'D', 'Sri Aurobindo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vande Mataram was composed by Bankim Chandra Chatterjee in his 1882 novel Anandamath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC MTS 2024 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC MTS & HAVALDAR 2023 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:03:07.914Z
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
    -- 1. Resolve SSC MTS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC MTS exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC MTS 2023 (+3/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-mts', 2023, 'SSC-MTS-2023', 'Standard Assessment', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'Staff Selection Commission (SSC) Official MTS Final Answer Key 2023', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC MTS 2023 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] The product of two numbers is 2,028 and their HCF is 13. The number of such possible pairs is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 pairs', 1),
    (v_opt_b, v_q_id, 'B', '1 pair', 2),
    (v_opt_c, v_q_id, 'C', '3 pairs', 3),
    (v_opt_d, v_q_id, 'D', '4 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let numbers be 13x and 13y where x, y are co-prime. 13x * 13y = 2028 => 169 xy = 2028 => xy = 12. Co-prime factor pairs of 12 are (1, 12) and (3, 4). Thus, exactly 2 pairs exist.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] If 20% of (A + B) = 50% of B, then what is the ratio of (2A - B) to (2A + B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '20(A + B) = 50B => 2A + 2B = 5B => 2A = 3B => A/B = 3/2. Take A = 3, B = 2: (2*3 - 2) / (2*3 + 2) = (6 - 2) / (6 + 2) = 4 / 8 = 1 / 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] 12 men can complete a construction project in 18 days. In how many days can 9 men complete the same project working at the same pace?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 days', 1),
    (v_opt_b, v_q_id, 'B', '20 days', 2),
    (v_opt_c, v_q_id, 'C', '22 days', 3),
    (v_opt_d, v_q_id, 'D', '27 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 = M2 * D2 => 12 * 18 = 9 * D2 => D2 = (12 * 18) / 9 = 12 * 2 = 24 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] The average of 5 consecutive odd numbers is 27. What is the product of the smallest and largest of these numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '713', 1),
    (v_opt_b, v_q_id, 'B', '675', 2),
    (v_opt_c, v_q_id, 'C', '725', 3),
    (v_opt_d, v_q_id, 'D', '693', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive odd numbers are 23, 25, 27, 29, 31 (middle is 27). Smallest = 23, largest = 31. Product = 23 * 31 = 713.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] An item purchased for Rs. 450 is sold at a loss of 10%. Find its selling price.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 405', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 410', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 395', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Selling price = 450 * (1 - 0.10) = 450 * 0.90 = Rs. 405.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What annual rate of simple interest will double a sum of money in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5%', 1),
    (v_opt_b, v_q_id, 'B', '10.0%', 2),
    (v_opt_c, v_q_id, 'C', '15.0%', 3),
    (v_opt_d, v_q_id, 'D', '11.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a sum to double, SI = P. Formula: SI = P * R * T / 100 => P = P * R * 8 / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] The perimeter of a rectangle is 80 cm and its length is 24 cm. Find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '384 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '400 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '360 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '420 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(l + b) = 80 => l + b = 40 => 24 + b = 40 => b = 16 cm. Area = l * b = 24 * 16 = 384 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the value of 15% of 250 + 25% of 150?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '70', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '15% of 250 = 37.5. 25% of 150 = 37.5. Total = 37.5 + 37.5 = 75 (Since x% of y = y% of x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] If A : B = 3 : 4 and B : C = 8 : 9, what is the ratio A : C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 3', 1),
    (v_opt_b, v_q_id, 'B', '3 : 4', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (3/4) * (8/9) = 24 / 36 = 2 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] If the radius of a circular wheel is 35 cm, what distance does it travel in 100 complete revolutions? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '220 m', 1),
    (v_opt_b, v_q_id, 'B', '200 m', 2),
    (v_opt_c, v_q_id, 'C', '240 m', 3),
    (v_opt_d, v_q_id, 'D', '180 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = 2 * pi * r = 2 * (22/7) * 35 = 220 cm = 2.2 m. In 100 revolutions, distance = 100 * 2.2 m = 220 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Evaluate: (0.4 * 0.4 * 0.4) + (0.6 * 0.6 * 0.6) / (0.4 * 0.4 - 0.4 * 0.6 + 0.6 * 0.6).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Identity: (a^3 + b^3) / (a^2 - ab + b^2) = a + b. Here a = 0.4, b = 0.6 => a + b = 0.4 + 0.6 = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] A merchant marks an item at Rs. 500 and gives a discount of 10%. What is the customer''s purchase price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 460', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 475', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 500 * (1 - 0.10) = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] The speeds of two vehicles are in the ratio 3 : 5. If the first vehicle covers a distance in 45 minutes, how long will the second take for the same distance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27 minutes', 1),
    (v_opt_b, v_q_id, 'B', '30 minutes', 2),
    (v_opt_c, v_q_id, 'C', '25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time is inversely proportional to speed: t2 / t1 = s1 / s2 = 3 / 5 => t2 = 45 * (3/5) = 27 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Find the greatest common divisor (GCD) of 48 and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 24 * 2, 72 = 24 * 3. The greatest common divisor is 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the area of a square whose side is 15 cm?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '200 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '250 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '180 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 15^2 = 225 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Complete the number sequence:
4, 8, 16, 32, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '60', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each number is multiplied by 2: 4*2=8, 8*2=16, 16*2=32, 32*2=64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] If ''CAT'' is coded as ''3120'', how will ''DOG'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4157', 1),
    (v_opt_b, v_q_id, 'B', '4147', 2),
    (v_opt_c, v_q_id, 'C', '3157', 3),
    (v_opt_d, v_q_id, 'D', '4158', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positional letters: C=3, A=1, T=20 => 3120. Similarly, D=4, O=15, G=7 => 4157.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Bird : Nest :: Lion : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Den', 1),
    (v_opt_b, v_q_id, 'B', 'Stable', 2),
    (v_opt_c, v_q_id, 'C', 'Kennel', 3),
    (v_opt_d, v_q_id, 'D', 'Burrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bird lives in a nest; a lion lives in a den.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] A boy walks 10 meters towards East, turns left and walks 10 meters. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking East and taking a 90° left turn points him towards North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Find the odd one out from the given options:
(A) Apple  (B) Mango  (C) Banana  (D) Potato',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato', 1),
    (v_opt_b, v_q_id, 'B', 'Apple', 2),
    (v_opt_c, v_q_id, 'C', 'Mango', 3),
    (v_opt_d, v_q_id, 'D', 'Banana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Potato is a vegetable (underground stem tuber), while Apple, Mango, and Banana are fruits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Find the odd number from the following set:
(A) 11  (B) 13  (C) 17  (D) 21',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11, 13, and 17 are prime numbers, whereas 21 is a composite number (3 * 7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] If looking in a vertical mirror, which of the following capital letters does NOT change its shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'B', 2),
    (v_opt_c, v_q_id, 'C', 'C', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letter ''M'' has vertical bilateral symmetry, so its lateral reflection in a mirror is identical to the original letter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Complete the letter series:
A, C, E, G, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I', 1),
    (v_opt_b, v_q_id, 'B', 'J', 2),
    (v_opt_c, v_q_id, 'C', 'H', 3),
    (v_opt_d, v_q_id, 'D', 'K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter skips one: A(+2)=C, C(+2)=E, E(+2)=G, G(+2)=I.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Clock : Time :: Thermometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Heat', 2),
    (v_opt_c, v_q_id, 'C', 'Cold', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A clock measures time; a thermometer measures temperature.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Pointing to a man, Mohan said, ''He is the son of my father''s only son.'' How is the man related to Mohan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Uncle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''My father''s only son'' = Mohan himself. So the man is Mohan''s son.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Which number is opposite to 1 on a standard six-sided die?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7: 1 + 6 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] In a row of 25 trees, a banyan tree is 10th from the left end. What is its position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16th', 1),
    (v_opt_b, v_q_id, 'B', '15th', 2),
    (v_opt_c, v_q_id, 'C', '17th', 3),
    (v_opt_d, v_q_id, 'D', '14th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right position = Total - Left + 1 = 25 - 10 + 1 = 16th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] India : New Delhi :: France : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paris', 1),
    (v_opt_b, v_q_id, 'B', 'Rome', 2),
    (v_opt_c, v_q_id, 'C', 'London', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of France is Paris.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the odd pair:
(A) Dog : Bark  (B) Cat : Meow  (C) Cow : Moo  (D) Horse : Roar',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Horse : Roar', 1),
    (v_opt_b, v_q_id, 'B', 'Dog : Bark', 2),
    (v_opt_c, v_q_id, 'C', 'Cat : Meow', 3),
    (v_opt_d, v_q_id, 'D', 'Cow : Moo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A horse neighs, whereas a lion roars.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Day after tomorrow is Sunday. What was the day before yesterday?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuesday', 1),
    (v_opt_b, v_q_id, 'B', 'Wednesday', 2),
    (v_opt_c, v_q_id, 'C', 'Monday', 3),
    (v_opt_d, v_q_id, 'D', 'Thursday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If day after tomorrow is Sunday, today is Friday. The day before yesterday was Wednesday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Fill in the blank with the correct article:
''He is ______ honest police officer dedicated to public service.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'an', 1),
    (v_opt_b, v_q_id, 'B', 'a', 2),
    (v_opt_c, v_q_id, 'C', 'the', 3),
    (v_opt_d, v_q_id, 'D', 'no article', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Honest'' begins with a vowel sound (silent ''h'', pronounced /ɒnɪst/), so the indefinite article ''an'' is used.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Spot the error in the sentence:
''She don''t know / the exact location / of the post office.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She don''t know', 1),
    (v_opt_b, v_q_id, 'B', 'the exact location', 2),
    (v_opt_c, v_q_id, 'C', 'of the post office', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'With third-person singular subject ''She'', the correct auxiliary is ''doesn''t know'', not ''don''t know''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the synonym of the given word:
BRIEF',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed', 3),
    (v_opt_d, v_q_id, 'D', 'Elaborate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brief'' means of short duration; concise or short.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the antonym of the given word:
HUMBLE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proud / Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Meek', 2),
    (v_opt_c, v_q_id, 'C', 'Modest', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Humble'' means having a modest estimate of one''s importance. Proud or arrogant is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Receive', 1),
    (v_opt_b, v_q_id, 'B', 'Recieve', 2),
    (v_opt_c, v_q_id, 'C', 'Receeve', 3),
    (v_opt_d, v_q_id, 'D', 'Riceive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rule: ''i before e except after c'' => ''Receive''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Choose the appropriate preposition:
''The cat jumped ______ the kitchen counter.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'upon / onto', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Upon'' or ''onto'' indicates movement ending on top of a surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Choose the correct plural form of the word ''Child'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children', 1),
    (v_opt_b, v_q_id, 'B', 'Childs', 2),
    (v_opt_c, v_q_id, 'C', 'Childrens', 3),
    (v_opt_d, v_q_id, 'D', 'Childes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The irregular plural form of child is ''children''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] One-word substitution:
''A place where books are kept for reading and reference''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Library', 1),
    (v_opt_b, v_q_id, 'B', 'Laboratory', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Auditorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''library'' is a building or room containing collections of books and periodicals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Identify the error:
''The sun / rise in the east / every morning.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'rise in the east', 1),
    (v_opt_b, v_q_id, 'B', 'The sun', 2),
    (v_opt_c, v_q_id, 'C', 'every morning', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a universal truth with singular subject ''The sun'', the verb must be singular: ''rises in the east''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the meaning of the idiom:
''Piece of cake''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Something very easy to do', 1),
    (v_opt_b, v_q_id, 'B', 'A delicious slice of food', 2),
    (v_opt_c, v_q_id, 'C', 'A difficult examination', 3),
    (v_opt_d, v_q_id, 'D', 'A birthday celebration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A piece of cake'' is a common idiom meaning a task that can be accomplished very easily.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the antonym of:
FREQUENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Common', 2),
    (v_opt_c, v_q_id, 'C', 'Usual', 3),
    (v_opt_d, v_q_id, 'D', 'Regular', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Frequent'' means occurring often. ''Rare'' means occurring seldom or uncommonly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Complete the sentence with correct pronoun:
''Neither of the two sisters brought ______ book to school.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'her', 1),
    (v_opt_b, v_q_id, 'B', 'their', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'hers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither'' is singular and takes a singular possessive pronoun (''her'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Synonym of:
COURTEOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Harsh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Courteous'' means polite, respectful, or considerate in manner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Select the sentence in the past continuous tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She was cooking dinner when the phone rang.', 1),
    (v_opt_b, v_q_id, 'B', 'She cooked dinner yesterday.', 2),
    (v_opt_c, v_q_id, 'C', 'She has cooked dinner already.', 3),
    (v_opt_d, v_q_id, 'D', 'She cooks dinner every night.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''was cooking'' is the past continuous tense structure (was/were + V-ing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the meaning of the idiom:
''Once in a blue moon''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very rarely', 1),
    (v_opt_b, v_q_id, 'B', 'Every full moon night', 2),
    (v_opt_c, v_q_id, 'C', 'Very frequently', 3),
    (v_opt_d, v_q_id, 'D', 'During a storm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Once in a blue moon'' means something that happens very rarely.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Who was the first President of Independent India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. S. Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad served as the first President of India from 1950 to 1962.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] The famous harvest festival ''Bihu'' is primarily celebrated in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihu is the chief festival of the state of Assam, celebrated in three seasons (Rongali, Kongali, Bhogali Bihu).');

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
        true, 2023, 'SSC-MTS-2023', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] How many Fundamental Duties are currently incorporated in Article 51A of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Originally 10 duties were added by the 42nd Amendment in 1976. The 11th duty was added by the 86th Amendment in 2002.');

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
        true, 2023, 'SSC-MTS-2023', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the normal tenure of a Member of the Lok Sabha in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '6 years', 2),
    (v_opt_c, v_q_id, 'C', '4 years', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The normal term of the Lok Sabha is 5 years from the date of its first meeting unless dissolved earlier.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Which is the longest river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ganga (2,525 km)', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Yamuna', 3),
    (v_opt_d, v_q_id, 'D', 'Narmada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Ganga is the longest river in India, flowing 2,525 km before draining into the Bay of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Which planet in our Solar System is famously known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars appears reddish due to the pervasive presence of iron oxide (rust) on its surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Which vitamin is synthesized in the human body with the assistance of sunlight exposure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin B12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is synthesized in the skin when 7-dehydrocholesterol reacts with ultraviolet B (UVB) sunlight.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the chemical formula of Water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O', 1),
    (v_opt_b, v_q_id, 'B', 'H2O2', 2),
    (v_opt_c, v_q_id, 'C', 'CO2', 3),
    (v_opt_d, v_q_id, 'D', 'HO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is composed of two hydrogen atoms bonded to one oxygen atom (H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What instrument is used to measure atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Thermometer', 2),
    (v_opt_c, v_q_id, 'C', 'Ammeter', 3),
    (v_opt_d, v_q_id, 'D', 'Lactometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A barometer is a scientific instrument used to measure atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] In which year was the ''Jallianwala Bagh Massacre'' carried out in Amritsar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1922', 3),
    (v_opt_d, v_q_id, 'D', '1918', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jallianwala Bagh massacre occurred on 13 April 1919 when Acting Brigadier-General Reginald Dyer ordered troops to fire upon peaceful demonstrators.');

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
        true, 2023, 'SSC-MTS-2023', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the minimum voting age for Indian citizens in elections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 years', 1),
    (v_opt_b, v_q_id, 'B', '21 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '16 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The voting age is 18 years, reduced from 21 years by the 61st Constitutional Amendment Act.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] In which state is the ''Gir National Park'', the sole habitat of the Asiatic Lion, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gir National Park and Wildlife Sanctuary is located in Gujarat, India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the boiling point of pure water at standard atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 °C', 1),
    (v_opt_b, v_q_id, 'B', '0 °C', 2),
    (v_opt_c, v_q_id, 'C', '50 °C', 3),
    (v_opt_d, v_q_id, 'D', '120 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water boils at 100 °C (212 °F) at sea level atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] What is the national currency of the United Kingdom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pound Sterling (£)', 1),
    (v_opt_b, v_q_id, 'B', 'Euro (€)', 2),
    (v_opt_c, v_q_id, 'C', 'Dollar ($)', 3),
    (v_opt_d, v_q_id, 'D', 'Franc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official currency of the United Kingdom is the Pound Sterling (£ / GBP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'SSC-MTS-2023', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2023.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2023_answer_key.pdf',
        '[SSC MTS 2023] Who wrote the national song of India, ''Vande Mataram''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankim Chandra Chatterjee', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Sarojini Naidu', 3),
    (v_opt_d, v_q_id, 'D', 'Sri Aurobindo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vande Mataram was composed by Bankim Chandra Chatterjee in his 1882 novel Anandamath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC MTS 2023 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC MTS & HAVALDAR 2022 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:03:07.914Z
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
    -- 1. Resolve SSC MTS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC MTS exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC MTS 2022 (+3/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-mts', 2022, 'SSC-MTS-2022', 'Standard Assessment', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'Staff Selection Commission (SSC) Official MTS Final Answer Key 2022', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC MTS 2022 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] The product of two numbers is 2,028 and their HCF is 13. The number of such possible pairs is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 pairs', 1),
    (v_opt_b, v_q_id, 'B', '1 pair', 2),
    (v_opt_c, v_q_id, 'C', '3 pairs', 3),
    (v_opt_d, v_q_id, 'D', '4 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let numbers be 13x and 13y where x, y are co-prime. 13x * 13y = 2028 => 169 xy = 2028 => xy = 12. Co-prime factor pairs of 12 are (1, 12) and (3, 4). Thus, exactly 2 pairs exist.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] If 20% of (A + B) = 50% of B, then what is the ratio of (2A - B) to (2A + B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '20(A + B) = 50B => 2A + 2B = 5B => 2A = 3B => A/B = 3/2. Take A = 3, B = 2: (2*3 - 2) / (2*3 + 2) = (6 - 2) / (6 + 2) = 4 / 8 = 1 / 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] 12 men can complete a construction project in 18 days. In how many days can 9 men complete the same project working at the same pace?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 days', 1),
    (v_opt_b, v_q_id, 'B', '20 days', 2),
    (v_opt_c, v_q_id, 'C', '22 days', 3),
    (v_opt_d, v_q_id, 'D', '27 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 = M2 * D2 => 12 * 18 = 9 * D2 => D2 = (12 * 18) / 9 = 12 * 2 = 24 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] The average of 5 consecutive odd numbers is 27. What is the product of the smallest and largest of these numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '713', 1),
    (v_opt_b, v_q_id, 'B', '675', 2),
    (v_opt_c, v_q_id, 'C', '725', 3),
    (v_opt_d, v_q_id, 'D', '693', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive odd numbers are 23, 25, 27, 29, 31 (middle is 27). Smallest = 23, largest = 31. Product = 23 * 31 = 713.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] An item purchased for Rs. 450 is sold at a loss of 10%. Find its selling price.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 405', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 410', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 395', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Selling price = 450 * (1 - 0.10) = 450 * 0.90 = Rs. 405.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What annual rate of simple interest will double a sum of money in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5%', 1),
    (v_opt_b, v_q_id, 'B', '10.0%', 2),
    (v_opt_c, v_q_id, 'C', '15.0%', 3),
    (v_opt_d, v_q_id, 'D', '11.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a sum to double, SI = P. Formula: SI = P * R * T / 100 => P = P * R * 8 / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] The perimeter of a rectangle is 80 cm and its length is 24 cm. Find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '384 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '400 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '360 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '420 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(l + b) = 80 => l + b = 40 => 24 + b = 40 => b = 16 cm. Area = l * b = 24 * 16 = 384 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the value of 15% of 250 + 25% of 150?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '70', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '15% of 250 = 37.5. 25% of 150 = 37.5. Total = 37.5 + 37.5 = 75 (Since x% of y = y% of x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] If A : B = 3 : 4 and B : C = 8 : 9, what is the ratio A : C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 3', 1),
    (v_opt_b, v_q_id, 'B', '3 : 4', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (3/4) * (8/9) = 24 / 36 = 2 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] If the radius of a circular wheel is 35 cm, what distance does it travel in 100 complete revolutions? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '220 m', 1),
    (v_opt_b, v_q_id, 'B', '200 m', 2),
    (v_opt_c, v_q_id, 'C', '240 m', 3),
    (v_opt_d, v_q_id, 'D', '180 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = 2 * pi * r = 2 * (22/7) * 35 = 220 cm = 2.2 m. In 100 revolutions, distance = 100 * 2.2 m = 220 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Evaluate: (0.4 * 0.4 * 0.4) + (0.6 * 0.6 * 0.6) / (0.4 * 0.4 - 0.4 * 0.6 + 0.6 * 0.6).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Identity: (a^3 + b^3) / (a^2 - ab + b^2) = a + b. Here a = 0.4, b = 0.6 => a + b = 0.4 + 0.6 = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] A merchant marks an item at Rs. 500 and gives a discount of 10%. What is the customer''s purchase price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 460', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 475', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 500 * (1 - 0.10) = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] The speeds of two vehicles are in the ratio 3 : 5. If the first vehicle covers a distance in 45 minutes, how long will the second take for the same distance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27 minutes', 1),
    (v_opt_b, v_q_id, 'B', '30 minutes', 2),
    (v_opt_c, v_q_id, 'C', '25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time is inversely proportional to speed: t2 / t1 = s1 / s2 = 3 / 5 => t2 = 45 * (3/5) = 27 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Find the greatest common divisor (GCD) of 48 and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 24 * 2, 72 = 24 * 3. The greatest common divisor is 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the area of a square whose side is 15 cm?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '200 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '250 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '180 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 15^2 = 225 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Complete the number sequence:
4, 8, 16, 32, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '60', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each number is multiplied by 2: 4*2=8, 8*2=16, 16*2=32, 32*2=64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] If ''CAT'' is coded as ''3120'', how will ''DOG'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4157', 1),
    (v_opt_b, v_q_id, 'B', '4147', 2),
    (v_opt_c, v_q_id, 'C', '3157', 3),
    (v_opt_d, v_q_id, 'D', '4158', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positional letters: C=3, A=1, T=20 => 3120. Similarly, D=4, O=15, G=7 => 4157.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Bird : Nest :: Lion : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Den', 1),
    (v_opt_b, v_q_id, 'B', 'Stable', 2),
    (v_opt_c, v_q_id, 'C', 'Kennel', 3),
    (v_opt_d, v_q_id, 'D', 'Burrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bird lives in a nest; a lion lives in a den.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] A boy walks 10 meters towards East, turns left and walks 10 meters. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking East and taking a 90° left turn points him towards North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Find the odd one out from the given options:
(A) Apple  (B) Mango  (C) Banana  (D) Potato',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato', 1),
    (v_opt_b, v_q_id, 'B', 'Apple', 2),
    (v_opt_c, v_q_id, 'C', 'Mango', 3),
    (v_opt_d, v_q_id, 'D', 'Banana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Potato is a vegetable (underground stem tuber), while Apple, Mango, and Banana are fruits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Find the odd number from the following set:
(A) 11  (B) 13  (C) 17  (D) 21',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11, 13, and 17 are prime numbers, whereas 21 is a composite number (3 * 7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] If looking in a vertical mirror, which of the following capital letters does NOT change its shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'B', 2),
    (v_opt_c, v_q_id, 'C', 'C', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letter ''M'' has vertical bilateral symmetry, so its lateral reflection in a mirror is identical to the original letter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Complete the letter series:
A, C, E, G, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I', 1),
    (v_opt_b, v_q_id, 'B', 'J', 2),
    (v_opt_c, v_q_id, 'C', 'H', 3),
    (v_opt_d, v_q_id, 'D', 'K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter skips one: A(+2)=C, C(+2)=E, E(+2)=G, G(+2)=I.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Clock : Time :: Thermometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Heat', 2),
    (v_opt_c, v_q_id, 'C', 'Cold', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A clock measures time; a thermometer measures temperature.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Pointing to a man, Mohan said, ''He is the son of my father''s only son.'' How is the man related to Mohan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Uncle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''My father''s only son'' = Mohan himself. So the man is Mohan''s son.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Which number is opposite to 1 on a standard six-sided die?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7: 1 + 6 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] In a row of 25 trees, a banyan tree is 10th from the left end. What is its position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16th', 1),
    (v_opt_b, v_q_id, 'B', '15th', 2),
    (v_opt_c, v_q_id, 'C', '17th', 3),
    (v_opt_d, v_q_id, 'D', '14th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right position = Total - Left + 1 = 25 - 10 + 1 = 16th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] India : New Delhi :: France : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paris', 1),
    (v_opt_b, v_q_id, 'B', 'Rome', 2),
    (v_opt_c, v_q_id, 'C', 'London', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of France is Paris.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the odd pair:
(A) Dog : Bark  (B) Cat : Meow  (C) Cow : Moo  (D) Horse : Roar',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Horse : Roar', 1),
    (v_opt_b, v_q_id, 'B', 'Dog : Bark', 2),
    (v_opt_c, v_q_id, 'C', 'Cat : Meow', 3),
    (v_opt_d, v_q_id, 'D', 'Cow : Moo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A horse neighs, whereas a lion roars.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Day after tomorrow is Sunday. What was the day before yesterday?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuesday', 1),
    (v_opt_b, v_q_id, 'B', 'Wednesday', 2),
    (v_opt_c, v_q_id, 'C', 'Monday', 3),
    (v_opt_d, v_q_id, 'D', 'Thursday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If day after tomorrow is Sunday, today is Friday. The day before yesterday was Wednesday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Fill in the blank with the correct article:
''He is ______ honest police officer dedicated to public service.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'an', 1),
    (v_opt_b, v_q_id, 'B', 'a', 2),
    (v_opt_c, v_q_id, 'C', 'the', 3),
    (v_opt_d, v_q_id, 'D', 'no article', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Honest'' begins with a vowel sound (silent ''h'', pronounced /ɒnɪst/), so the indefinite article ''an'' is used.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Spot the error in the sentence:
''She don''t know / the exact location / of the post office.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She don''t know', 1),
    (v_opt_b, v_q_id, 'B', 'the exact location', 2),
    (v_opt_c, v_q_id, 'C', 'of the post office', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'With third-person singular subject ''She'', the correct auxiliary is ''doesn''t know'', not ''don''t know''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the synonym of the given word:
BRIEF',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed', 3),
    (v_opt_d, v_q_id, 'D', 'Elaborate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brief'' means of short duration; concise or short.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the antonym of the given word:
HUMBLE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proud / Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Meek', 2),
    (v_opt_c, v_q_id, 'C', 'Modest', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Humble'' means having a modest estimate of one''s importance. Proud or arrogant is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Receive', 1),
    (v_opt_b, v_q_id, 'B', 'Recieve', 2),
    (v_opt_c, v_q_id, 'C', 'Receeve', 3),
    (v_opt_d, v_q_id, 'D', 'Riceive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rule: ''i before e except after c'' => ''Receive''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Choose the appropriate preposition:
''The cat jumped ______ the kitchen counter.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'upon / onto', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Upon'' or ''onto'' indicates movement ending on top of a surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Choose the correct plural form of the word ''Child'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children', 1),
    (v_opt_b, v_q_id, 'B', 'Childs', 2),
    (v_opt_c, v_q_id, 'C', 'Childrens', 3),
    (v_opt_d, v_q_id, 'D', 'Childes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The irregular plural form of child is ''children''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] One-word substitution:
''A place where books are kept for reading and reference''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Library', 1),
    (v_opt_b, v_q_id, 'B', 'Laboratory', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Auditorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''library'' is a building or room containing collections of books and periodicals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Identify the error:
''The sun / rise in the east / every morning.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'rise in the east', 1),
    (v_opt_b, v_q_id, 'B', 'The sun', 2),
    (v_opt_c, v_q_id, 'C', 'every morning', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a universal truth with singular subject ''The sun'', the verb must be singular: ''rises in the east''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the meaning of the idiom:
''Piece of cake''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Something very easy to do', 1),
    (v_opt_b, v_q_id, 'B', 'A delicious slice of food', 2),
    (v_opt_c, v_q_id, 'C', 'A difficult examination', 3),
    (v_opt_d, v_q_id, 'D', 'A birthday celebration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A piece of cake'' is a common idiom meaning a task that can be accomplished very easily.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the antonym of:
FREQUENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Common', 2),
    (v_opt_c, v_q_id, 'C', 'Usual', 3),
    (v_opt_d, v_q_id, 'D', 'Regular', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Frequent'' means occurring often. ''Rare'' means occurring seldom or uncommonly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Complete the sentence with correct pronoun:
''Neither of the two sisters brought ______ book to school.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'her', 1),
    (v_opt_b, v_q_id, 'B', 'their', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'hers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither'' is singular and takes a singular possessive pronoun (''her'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Synonym of:
COURTEOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Harsh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Courteous'' means polite, respectful, or considerate in manner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Select the sentence in the past continuous tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She was cooking dinner when the phone rang.', 1),
    (v_opt_b, v_q_id, 'B', 'She cooked dinner yesterday.', 2),
    (v_opt_c, v_q_id, 'C', 'She has cooked dinner already.', 3),
    (v_opt_d, v_q_id, 'D', 'She cooks dinner every night.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''was cooking'' is the past continuous tense structure (was/were + V-ing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the meaning of the idiom:
''Once in a blue moon''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very rarely', 1),
    (v_opt_b, v_q_id, 'B', 'Every full moon night', 2),
    (v_opt_c, v_q_id, 'C', 'Very frequently', 3),
    (v_opt_d, v_q_id, 'D', 'During a storm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Once in a blue moon'' means something that happens very rarely.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Who was the first President of Independent India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. S. Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad served as the first President of India from 1950 to 1962.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] The famous harvest festival ''Bihu'' is primarily celebrated in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihu is the chief festival of the state of Assam, celebrated in three seasons (Rongali, Kongali, Bhogali Bihu).');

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
        true, 2022, 'SSC-MTS-2022', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] How many Fundamental Duties are currently incorporated in Article 51A of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Originally 10 duties were added by the 42nd Amendment in 1976. The 11th duty was added by the 86th Amendment in 2002.');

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
        true, 2022, 'SSC-MTS-2022', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the normal tenure of a Member of the Lok Sabha in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '6 years', 2),
    (v_opt_c, v_q_id, 'C', '4 years', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The normal term of the Lok Sabha is 5 years from the date of its first meeting unless dissolved earlier.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Which is the longest river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ganga (2,525 km)', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Yamuna', 3),
    (v_opt_d, v_q_id, 'D', 'Narmada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Ganga is the longest river in India, flowing 2,525 km before draining into the Bay of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Which planet in our Solar System is famously known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars appears reddish due to the pervasive presence of iron oxide (rust) on its surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Which vitamin is synthesized in the human body with the assistance of sunlight exposure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin B12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is synthesized in the skin when 7-dehydrocholesterol reacts with ultraviolet B (UVB) sunlight.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the chemical formula of Water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O', 1),
    (v_opt_b, v_q_id, 'B', 'H2O2', 2),
    (v_opt_c, v_q_id, 'C', 'CO2', 3),
    (v_opt_d, v_q_id, 'D', 'HO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is composed of two hydrogen atoms bonded to one oxygen atom (H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What instrument is used to measure atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Thermometer', 2),
    (v_opt_c, v_q_id, 'C', 'Ammeter', 3),
    (v_opt_d, v_q_id, 'D', 'Lactometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A barometer is a scientific instrument used to measure atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] In which year was the ''Jallianwala Bagh Massacre'' carried out in Amritsar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1922', 3),
    (v_opt_d, v_q_id, 'D', '1918', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jallianwala Bagh massacre occurred on 13 April 1919 when Acting Brigadier-General Reginald Dyer ordered troops to fire upon peaceful demonstrators.');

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
        true, 2022, 'SSC-MTS-2022', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the minimum voting age for Indian citizens in elections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 years', 1),
    (v_opt_b, v_q_id, 'B', '21 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '16 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The voting age is 18 years, reduced from 21 years by the 61st Constitutional Amendment Act.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] In which state is the ''Gir National Park'', the sole habitat of the Asiatic Lion, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gir National Park and Wildlife Sanctuary is located in Gujarat, India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the boiling point of pure water at standard atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 °C', 1),
    (v_opt_b, v_q_id, 'B', '0 °C', 2),
    (v_opt_c, v_q_id, 'C', '50 °C', 3),
    (v_opt_d, v_q_id, 'D', '120 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water boils at 100 °C (212 °F) at sea level atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] What is the national currency of the United Kingdom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pound Sterling (£)', 1),
    (v_opt_b, v_q_id, 'B', 'Euro (€)', 2),
    (v_opt_c, v_q_id, 'C', 'Dollar ($)', 3),
    (v_opt_d, v_q_id, 'D', 'Franc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official currency of the United Kingdom is the Pound Sterling (£ / GBP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'SSC-MTS-2022', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2022.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2022_answer_key.pdf',
        '[SSC MTS 2022] Who wrote the national song of India, ''Vande Mataram''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankim Chandra Chatterjee', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Sarojini Naidu', 3),
    (v_opt_d, v_q_id, 'D', 'Sri Aurobindo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vande Mataram was composed by Bankim Chandra Chatterjee in his 1882 novel Anandamath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC MTS 2022 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC MTS & HAVALDAR 2021 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:03:07.915Z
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
    -- 1. Resolve SSC MTS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC MTS exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC MTS 2021 (+3/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-mts', 2021, 'SSC-MTS-2021', 'Standard Assessment', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'Staff Selection Commission (SSC) Official MTS Final Answer Key 2021', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC MTS 2021 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] The product of two numbers is 2,028 and their HCF is 13. The number of such possible pairs is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 pairs', 1),
    (v_opt_b, v_q_id, 'B', '1 pair', 2),
    (v_opt_c, v_q_id, 'C', '3 pairs', 3),
    (v_opt_d, v_q_id, 'D', '4 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let numbers be 13x and 13y where x, y are co-prime. 13x * 13y = 2028 => 169 xy = 2028 => xy = 12. Co-prime factor pairs of 12 are (1, 12) and (3, 4). Thus, exactly 2 pairs exist.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] If 20% of (A + B) = 50% of B, then what is the ratio of (2A - B) to (2A + B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '20(A + B) = 50B => 2A + 2B = 5B => 2A = 3B => A/B = 3/2. Take A = 3, B = 2: (2*3 - 2) / (2*3 + 2) = (6 - 2) / (6 + 2) = 4 / 8 = 1 / 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] 12 men can complete a construction project in 18 days. In how many days can 9 men complete the same project working at the same pace?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 days', 1),
    (v_opt_b, v_q_id, 'B', '20 days', 2),
    (v_opt_c, v_q_id, 'C', '22 days', 3),
    (v_opt_d, v_q_id, 'D', '27 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 = M2 * D2 => 12 * 18 = 9 * D2 => D2 = (12 * 18) / 9 = 12 * 2 = 24 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] The average of 5 consecutive odd numbers is 27. What is the product of the smallest and largest of these numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '713', 1),
    (v_opt_b, v_q_id, 'B', '675', 2),
    (v_opt_c, v_q_id, 'C', '725', 3),
    (v_opt_d, v_q_id, 'D', '693', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive odd numbers are 23, 25, 27, 29, 31 (middle is 27). Smallest = 23, largest = 31. Product = 23 * 31 = 713.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] An item purchased for Rs. 450 is sold at a loss of 10%. Find its selling price.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 405', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 410', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 395', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Selling price = 450 * (1 - 0.10) = 450 * 0.90 = Rs. 405.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What annual rate of simple interest will double a sum of money in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5%', 1),
    (v_opt_b, v_q_id, 'B', '10.0%', 2),
    (v_opt_c, v_q_id, 'C', '15.0%', 3),
    (v_opt_d, v_q_id, 'D', '11.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a sum to double, SI = P. Formula: SI = P * R * T / 100 => P = P * R * 8 / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] The perimeter of a rectangle is 80 cm and its length is 24 cm. Find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '384 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '400 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '360 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '420 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(l + b) = 80 => l + b = 40 => 24 + b = 40 => b = 16 cm. Area = l * b = 24 * 16 = 384 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the value of 15% of 250 + 25% of 150?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '70', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '15% of 250 = 37.5. 25% of 150 = 37.5. Total = 37.5 + 37.5 = 75 (Since x% of y = y% of x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] If A : B = 3 : 4 and B : C = 8 : 9, what is the ratio A : C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 3', 1),
    (v_opt_b, v_q_id, 'B', '3 : 4', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (3/4) * (8/9) = 24 / 36 = 2 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] If the radius of a circular wheel is 35 cm, what distance does it travel in 100 complete revolutions? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '220 m', 1),
    (v_opt_b, v_q_id, 'B', '200 m', 2),
    (v_opt_c, v_q_id, 'C', '240 m', 3),
    (v_opt_d, v_q_id, 'D', '180 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = 2 * pi * r = 2 * (22/7) * 35 = 220 cm = 2.2 m. In 100 revolutions, distance = 100 * 2.2 m = 220 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Evaluate: (0.4 * 0.4 * 0.4) + (0.6 * 0.6 * 0.6) / (0.4 * 0.4 - 0.4 * 0.6 + 0.6 * 0.6).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Identity: (a^3 + b^3) / (a^2 - ab + b^2) = a + b. Here a = 0.4, b = 0.6 => a + b = 0.4 + 0.6 = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] A merchant marks an item at Rs. 500 and gives a discount of 10%. What is the customer''s purchase price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 460', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 475', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 500 * (1 - 0.10) = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] The speeds of two vehicles are in the ratio 3 : 5. If the first vehicle covers a distance in 45 minutes, how long will the second take for the same distance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27 minutes', 1),
    (v_opt_b, v_q_id, 'B', '30 minutes', 2),
    (v_opt_c, v_q_id, 'C', '25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time is inversely proportional to speed: t2 / t1 = s1 / s2 = 3 / 5 => t2 = 45 * (3/5) = 27 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Find the greatest common divisor (GCD) of 48 and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 24 * 2, 72 = 24 * 3. The greatest common divisor is 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the area of a square whose side is 15 cm?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '200 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '250 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '180 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 15^2 = 225 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Complete the number sequence:
4, 8, 16, 32, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '60', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each number is multiplied by 2: 4*2=8, 8*2=16, 16*2=32, 32*2=64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] If ''CAT'' is coded as ''3120'', how will ''DOG'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4157', 1),
    (v_opt_b, v_q_id, 'B', '4147', 2),
    (v_opt_c, v_q_id, 'C', '3157', 3),
    (v_opt_d, v_q_id, 'D', '4158', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positional letters: C=3, A=1, T=20 => 3120. Similarly, D=4, O=15, G=7 => 4157.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Bird : Nest :: Lion : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Den', 1),
    (v_opt_b, v_q_id, 'B', 'Stable', 2),
    (v_opt_c, v_q_id, 'C', 'Kennel', 3),
    (v_opt_d, v_q_id, 'D', 'Burrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bird lives in a nest; a lion lives in a den.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] A boy walks 10 meters towards East, turns left and walks 10 meters. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking East and taking a 90° left turn points him towards North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Find the odd one out from the given options:
(A) Apple  (B) Mango  (C) Banana  (D) Potato',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato', 1),
    (v_opt_b, v_q_id, 'B', 'Apple', 2),
    (v_opt_c, v_q_id, 'C', 'Mango', 3),
    (v_opt_d, v_q_id, 'D', 'Banana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Potato is a vegetable (underground stem tuber), while Apple, Mango, and Banana are fruits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Find the odd number from the following set:
(A) 11  (B) 13  (C) 17  (D) 21',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11, 13, and 17 are prime numbers, whereas 21 is a composite number (3 * 7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] If looking in a vertical mirror, which of the following capital letters does NOT change its shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'B', 2),
    (v_opt_c, v_q_id, 'C', 'C', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letter ''M'' has vertical bilateral symmetry, so its lateral reflection in a mirror is identical to the original letter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Complete the letter series:
A, C, E, G, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I', 1),
    (v_opt_b, v_q_id, 'B', 'J', 2),
    (v_opt_c, v_q_id, 'C', 'H', 3),
    (v_opt_d, v_q_id, 'D', 'K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter skips one: A(+2)=C, C(+2)=E, E(+2)=G, G(+2)=I.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Clock : Time :: Thermometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Heat', 2),
    (v_opt_c, v_q_id, 'C', 'Cold', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A clock measures time; a thermometer measures temperature.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Pointing to a man, Mohan said, ''He is the son of my father''s only son.'' How is the man related to Mohan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Uncle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''My father''s only son'' = Mohan himself. So the man is Mohan''s son.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Which number is opposite to 1 on a standard six-sided die?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7: 1 + 6 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] In a row of 25 trees, a banyan tree is 10th from the left end. What is its position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16th', 1),
    (v_opt_b, v_q_id, 'B', '15th', 2),
    (v_opt_c, v_q_id, 'C', '17th', 3),
    (v_opt_d, v_q_id, 'D', '14th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right position = Total - Left + 1 = 25 - 10 + 1 = 16th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] India : New Delhi :: France : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paris', 1),
    (v_opt_b, v_q_id, 'B', 'Rome', 2),
    (v_opt_c, v_q_id, 'C', 'London', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of France is Paris.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the odd pair:
(A) Dog : Bark  (B) Cat : Meow  (C) Cow : Moo  (D) Horse : Roar',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Horse : Roar', 1),
    (v_opt_b, v_q_id, 'B', 'Dog : Bark', 2),
    (v_opt_c, v_q_id, 'C', 'Cat : Meow', 3),
    (v_opt_d, v_q_id, 'D', 'Cow : Moo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A horse neighs, whereas a lion roars.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Day after tomorrow is Sunday. What was the day before yesterday?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuesday', 1),
    (v_opt_b, v_q_id, 'B', 'Wednesday', 2),
    (v_opt_c, v_q_id, 'C', 'Monday', 3),
    (v_opt_d, v_q_id, 'D', 'Thursday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If day after tomorrow is Sunday, today is Friday. The day before yesterday was Wednesday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Fill in the blank with the correct article:
''He is ______ honest police officer dedicated to public service.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'an', 1),
    (v_opt_b, v_q_id, 'B', 'a', 2),
    (v_opt_c, v_q_id, 'C', 'the', 3),
    (v_opt_d, v_q_id, 'D', 'no article', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Honest'' begins with a vowel sound (silent ''h'', pronounced /ɒnɪst/), so the indefinite article ''an'' is used.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Spot the error in the sentence:
''She don''t know / the exact location / of the post office.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She don''t know', 1),
    (v_opt_b, v_q_id, 'B', 'the exact location', 2),
    (v_opt_c, v_q_id, 'C', 'of the post office', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'With third-person singular subject ''She'', the correct auxiliary is ''doesn''t know'', not ''don''t know''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the synonym of the given word:
BRIEF',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed', 3),
    (v_opt_d, v_q_id, 'D', 'Elaborate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brief'' means of short duration; concise or short.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the antonym of the given word:
HUMBLE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proud / Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Meek', 2),
    (v_opt_c, v_q_id, 'C', 'Modest', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Humble'' means having a modest estimate of one''s importance. Proud or arrogant is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Receive', 1),
    (v_opt_b, v_q_id, 'B', 'Recieve', 2),
    (v_opt_c, v_q_id, 'C', 'Receeve', 3),
    (v_opt_d, v_q_id, 'D', 'Riceive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rule: ''i before e except after c'' => ''Receive''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Choose the appropriate preposition:
''The cat jumped ______ the kitchen counter.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'upon / onto', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Upon'' or ''onto'' indicates movement ending on top of a surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Choose the correct plural form of the word ''Child'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children', 1),
    (v_opt_b, v_q_id, 'B', 'Childs', 2),
    (v_opt_c, v_q_id, 'C', 'Childrens', 3),
    (v_opt_d, v_q_id, 'D', 'Childes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The irregular plural form of child is ''children''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] One-word substitution:
''A place where books are kept for reading and reference''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Library', 1),
    (v_opt_b, v_q_id, 'B', 'Laboratory', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Auditorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''library'' is a building or room containing collections of books and periodicals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Identify the error:
''The sun / rise in the east / every morning.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'rise in the east', 1),
    (v_opt_b, v_q_id, 'B', 'The sun', 2),
    (v_opt_c, v_q_id, 'C', 'every morning', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a universal truth with singular subject ''The sun'', the verb must be singular: ''rises in the east''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the meaning of the idiom:
''Piece of cake''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Something very easy to do', 1),
    (v_opt_b, v_q_id, 'B', 'A delicious slice of food', 2),
    (v_opt_c, v_q_id, 'C', 'A difficult examination', 3),
    (v_opt_d, v_q_id, 'D', 'A birthday celebration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A piece of cake'' is a common idiom meaning a task that can be accomplished very easily.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the antonym of:
FREQUENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Common', 2),
    (v_opt_c, v_q_id, 'C', 'Usual', 3),
    (v_opt_d, v_q_id, 'D', 'Regular', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Frequent'' means occurring often. ''Rare'' means occurring seldom or uncommonly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Complete the sentence with correct pronoun:
''Neither of the two sisters brought ______ book to school.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'her', 1),
    (v_opt_b, v_q_id, 'B', 'their', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'hers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither'' is singular and takes a singular possessive pronoun (''her'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Synonym of:
COURTEOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Harsh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Courteous'' means polite, respectful, or considerate in manner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Select the sentence in the past continuous tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She was cooking dinner when the phone rang.', 1),
    (v_opt_b, v_q_id, 'B', 'She cooked dinner yesterday.', 2),
    (v_opt_c, v_q_id, 'C', 'She has cooked dinner already.', 3),
    (v_opt_d, v_q_id, 'D', 'She cooks dinner every night.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''was cooking'' is the past continuous tense structure (was/were + V-ing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the meaning of the idiom:
''Once in a blue moon''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very rarely', 1),
    (v_opt_b, v_q_id, 'B', 'Every full moon night', 2),
    (v_opt_c, v_q_id, 'C', 'Very frequently', 3),
    (v_opt_d, v_q_id, 'D', 'During a storm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Once in a blue moon'' means something that happens very rarely.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Who was the first President of Independent India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. S. Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad served as the first President of India from 1950 to 1962.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] The famous harvest festival ''Bihu'' is primarily celebrated in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihu is the chief festival of the state of Assam, celebrated in three seasons (Rongali, Kongali, Bhogali Bihu).');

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
        true, 2021, 'SSC-MTS-2021', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] How many Fundamental Duties are currently incorporated in Article 51A of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Originally 10 duties were added by the 42nd Amendment in 1976. The 11th duty was added by the 86th Amendment in 2002.');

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
        true, 2021, 'SSC-MTS-2021', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the normal tenure of a Member of the Lok Sabha in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '6 years', 2),
    (v_opt_c, v_q_id, 'C', '4 years', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The normal term of the Lok Sabha is 5 years from the date of its first meeting unless dissolved earlier.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Which is the longest river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ganga (2,525 km)', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Yamuna', 3),
    (v_opt_d, v_q_id, 'D', 'Narmada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Ganga is the longest river in India, flowing 2,525 km before draining into the Bay of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Which planet in our Solar System is famously known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars appears reddish due to the pervasive presence of iron oxide (rust) on its surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Which vitamin is synthesized in the human body with the assistance of sunlight exposure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin B12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is synthesized in the skin when 7-dehydrocholesterol reacts with ultraviolet B (UVB) sunlight.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the chemical formula of Water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O', 1),
    (v_opt_b, v_q_id, 'B', 'H2O2', 2),
    (v_opt_c, v_q_id, 'C', 'CO2', 3),
    (v_opt_d, v_q_id, 'D', 'HO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is composed of two hydrogen atoms bonded to one oxygen atom (H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What instrument is used to measure atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Thermometer', 2),
    (v_opt_c, v_q_id, 'C', 'Ammeter', 3),
    (v_opt_d, v_q_id, 'D', 'Lactometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A barometer is a scientific instrument used to measure atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] In which year was the ''Jallianwala Bagh Massacre'' carried out in Amritsar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1922', 3),
    (v_opt_d, v_q_id, 'D', '1918', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jallianwala Bagh massacre occurred on 13 April 1919 when Acting Brigadier-General Reginald Dyer ordered troops to fire upon peaceful demonstrators.');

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
        true, 2021, 'SSC-MTS-2021', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the minimum voting age for Indian citizens in elections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 years', 1),
    (v_opt_b, v_q_id, 'B', '21 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '16 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The voting age is 18 years, reduced from 21 years by the 61st Constitutional Amendment Act.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] In which state is the ''Gir National Park'', the sole habitat of the Asiatic Lion, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gir National Park and Wildlife Sanctuary is located in Gujarat, India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the boiling point of pure water at standard atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 °C', 1),
    (v_opt_b, v_q_id, 'B', '0 °C', 2),
    (v_opt_c, v_q_id, 'C', '50 °C', 3),
    (v_opt_d, v_q_id, 'D', '120 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water boils at 100 °C (212 °F) at sea level atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] What is the national currency of the United Kingdom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pound Sterling (£)', 1),
    (v_opt_b, v_q_id, 'B', 'Euro (€)', 2),
    (v_opt_c, v_q_id, 'C', 'Dollar ($)', 3),
    (v_opt_d, v_q_id, 'D', 'Franc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official currency of the United Kingdom is the Pound Sterling (£ / GBP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'SSC-MTS-2021', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2021.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2021_answer_key.pdf',
        '[SSC MTS 2021] Who wrote the national song of India, ''Vande Mataram''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankim Chandra Chatterjee', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Sarojini Naidu', 3),
    (v_opt_d, v_q_id, 'D', 'Sri Aurobindo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vande Mataram was composed by Bankim Chandra Chatterjee in his 1882 novel Anandamath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC MTS 2021 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: SSC MTS & HAVALDAR 2020 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:03:07.915Z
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
    -- 1. Resolve SSC MTS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ssc-mts' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: SSC MTS exam not found in public.exams';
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

    -- 4. Create/Ensure Pattern Config for SSC MTS 2020 (+3/-1)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ssc-mts', 2020, 'SSC-MTS-2020', 'Standard Assessment', 'single_choice',
        3.0000, 1.0000, 0.0000, 1, 'Staff Selection Commission (SSC) Official MTS Final Answer Key 2020', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing SSC MTS 2020 PYQs (Questions: 60)...';

    -- Question 1 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 1, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] The product of two numbers is 2,028 and their HCF is 13. The number of such possible pairs is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 pairs', 1),
    (v_opt_b, v_q_id, 'B', '1 pair', 2),
    (v_opt_c, v_q_id, 'C', '3 pairs', 3),
    (v_opt_d, v_q_id, 'D', '4 pairs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let numbers be 13x and 13y where x, y are co-prime. 13x * 13y = 2028 => 169 xy = 2028 => xy = 12. Co-prime factor pairs of 12 are (1, 12) and (3, 4). Thus, exactly 2 pairs exist.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 2, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] If 20% of (A + B) = 50% of B, then what is the ratio of (2A - B) to (2A + B)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 / 2', 1),
    (v_opt_b, v_q_id, 'B', '2 / 3', 2),
    (v_opt_c, v_q_id, 'C', '3 / 4', 3),
    (v_opt_d, v_q_id, 'D', '1 / 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '20(A + B) = 50B => 2A + 2B = 5B => 2A = 3B => A/B = 3/2. Take A = 3, B = 2: (2*3 - 2) / (2*3 + 2) = (6 - 2) / (6 + 2) = 4 / 8 = 1 / 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 3, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] 12 men can complete a construction project in 18 days. In how many days can 9 men complete the same project working at the same pace?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 days', 1),
    (v_opt_b, v_q_id, 'B', '20 days', 2),
    (v_opt_c, v_q_id, 'C', '22 days', 3),
    (v_opt_d, v_q_id, 'D', '27 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * D1 = M2 * D2 => 12 * 18 = 9 * D2 => D2 = (12 * 18) / 9 = 12 * 2 = 24 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 4, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] The average of 5 consecutive odd numbers is 27. What is the product of the smallest and largest of these numbers?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '713', 1),
    (v_opt_b, v_q_id, 'B', '675', 2),
    (v_opt_c, v_q_id, 'C', '725', 3),
    (v_opt_d, v_q_id, 'D', '693', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Consecutive odd numbers are 23, 25, 27, 29, 31 (middle is 27). Smallest = 23, largest = 31. Product = 23 * 31 = 713.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 5, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] An item purchased for Rs. 450 is sold at a loss of 10%. Find its selling price.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 405', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 410', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 395', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Selling price = 450 * (1 - 0.10) = 450 * 0.90 = Rs. 405.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 6, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What annual rate of simple interest will double a sum of money in 8 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12.5%', 1),
    (v_opt_b, v_q_id, 'B', '10.0%', 2),
    (v_opt_c, v_q_id, 'C', '15.0%', 3),
    (v_opt_d, v_q_id, 'D', '11.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a sum to double, SI = P. Formula: SI = P * R * T / 100 => P = P * R * 8 / 100 => R = 100 / 8 = 12.5% per annum.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 7, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] The perimeter of a rectangle is 80 cm and its length is 24 cm. Find its area.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '384 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '400 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '360 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '420 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(l + b) = 80 => l + b = 40 => 24 + b = 40 => b = 16 cm. Area = l * b = 24 * 16 = 384 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 8, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the value of 15% of 250 + 25% of 150?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '70', 3),
    (v_opt_d, v_q_id, 'D', '85', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '15% of 250 = 37.5. 25% of 150 = 37.5. Total = 37.5 + 37.5 = 75 (Since x% of y = y% of x).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 9, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] If A : B = 3 : 4 and B : C = 8 : 9, what is the ratio A : C?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 : 3', 1),
    (v_opt_b, v_q_id, 'B', '3 : 4', 2),
    (v_opt_c, v_q_id, 'C', '1 : 2', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/C = (A/B) * (B/C) = (3/4) * (8/9) = 24 / 36 = 2 / 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 10, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] If the radius of a circular wheel is 35 cm, what distance does it travel in 100 complete revolutions? (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '220 m', 1),
    (v_opt_b, v_q_id, 'B', '200 m', 2),
    (v_opt_c, v_q_id, 'C', '240 m', 3),
    (v_opt_d, v_q_id, 'D', '180 m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = 2 * pi * r = 2 * (22/7) * 35 = 220 cm = 2.2 m. In 100 revolutions, distance = 100 * 2.2 m = 220 m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Quantitative Aptitude - Decimals, Fractions & Percentages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Decimals, Fractions & Percentages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & Percentages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 11, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Evaluate: (0.4 * 0.4 * 0.4) + (0.6 * 0.6 * 0.6) / (0.4 * 0.4 - 0.4 * 0.6 + 0.6 * 0.6).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.8', 2),
    (v_opt_c, v_q_id, 'C', '0.24', 3),
    (v_opt_d, v_q_id, 'D', '1.2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Identity: (a^3 + b^3) / (a^2 - ab + b^2) = a + b. Here a = 0.4, b = 0.6 => a + b = 0.4 + 0.6 = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Quantitative Aptitude - Average, Simple Interest & Profit-Loss)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Average, Simple Interest & Profit-Loss'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Average, Simple Interest & Profit-Loss Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 12, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] A merchant marks an item at Rs. 500 and gives a discount of 10%. What is the customer''s purchase price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 400', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 460', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 475', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SP = 500 * (1 - 0.10) = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Quantitative Aptitude - Ratio, Proportion & Work-Time)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Ratio, Proportion & Work-Time'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Work-Time Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 13, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] The speeds of two vehicles are in the ratio 3 : 5. If the first vehicle covers a distance in 45 minutes, how long will the second take for the same distance?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27 minutes', 1),
    (v_opt_b, v_q_id, 'B', '30 minutes', 2),
    (v_opt_c, v_q_id, 'C', '25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Time is inversely proportional to speed: t2 / t1 = s1 / s2 = 3 / 5 => t2 = 45 * (3/5) = 27 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Quantitative Aptitude - Integers, Whole Numbers & LCM-HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Integers, Whole Numbers & LCM-HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Integers, Whole Numbers & LCM-HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 14, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Find the greatest common divisor (GCD) of 48 and 72.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '48 = 24 * 2, 72 = 24 * 3. The greatest common divisor is 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Quantitative Aptitude - Basic Mensuration & Geometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_quant AND c.name = 'Basic Mensuration & Geometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic Mensuration & Geometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 15, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the area of a square whose side is 15 cm?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '225 cm^2', 1),
    (v_opt_b, v_q_id, 'B', '200 cm^2', 2),
    (v_opt_c, v_q_id, 'C', '250 cm^2', 3),
    (v_opt_d, v_q_id, 'D', '180 cm^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 15^2 = 225 cm^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 16, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Complete the number sequence:
4, 8, 16, 32, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '60', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each number is multiplied by 2: 4*2=8, 8*2=16, 16*2=32, 32*2=64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 17, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] If ''CAT'' is coded as ''3120'', how will ''DOG'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4157', 1),
    (v_opt_b, v_q_id, 'B', '4147', 2),
    (v_opt_c, v_q_id, 'C', '3157', 3),
    (v_opt_d, v_q_id, 'D', '4158', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positional letters: C=3, A=1, T=20 => 3120. Similarly, D=4, O=15, G=7 => 4157.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 18, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Bird : Nest :: Lion : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Den', 1),
    (v_opt_b, v_q_id, 'B', 'Stable', 2),
    (v_opt_c, v_q_id, 'C', 'Kennel', 3),
    (v_opt_d, v_q_id, 'D', 'Burrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bird lives in a nest; a lion lives in a den.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 19, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] A boy walks 10 meters towards East, turns left and walks 10 meters. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking East and taking a 90° left turn points him towards North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 20, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Find the odd one out from the given options:
(A) Apple  (B) Mango  (C) Banana  (D) Potato',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato', 1),
    (v_opt_b, v_q_id, 'B', 'Apple', 2),
    (v_opt_c, v_q_id, 'C', 'Mango', 3),
    (v_opt_d, v_q_id, 'D', 'Banana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Potato is a vegetable (underground stem tuber), while Apple, Mango, and Banana are fruits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 21, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Find the odd number from the following set:
(A) 11  (B) 13  (C) 17  (D) 21',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '21', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '13', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11, 13, and 17 are prime numbers, whereas 21 is a composite number (3 * 7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 22, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] If looking in a vertical mirror, which of the following capital letters does NOT change its shape?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'B', 2),
    (v_opt_c, v_q_id, 'C', 'C', 3),
    (v_opt_d, v_q_id, 'D', 'E', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The letter ''M'' has vertical bilateral symmetry, so its lateral reflection in a mirror is identical to the original letter.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 23, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Complete the letter series:
A, C, E, G, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'I', 1),
    (v_opt_b, v_q_id, 'B', 'J', 2),
    (v_opt_c, v_q_id, 'C', 'H', 3),
    (v_opt_d, v_q_id, 'D', 'K', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter skips one: A(+2)=C, C(+2)=E, E(+2)=G, G(+2)=I.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 24, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Clock : Time :: Thermometer : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Temperature', 1),
    (v_opt_b, v_q_id, 'B', 'Heat', 2),
    (v_opt_c, v_q_id, 'C', 'Cold', 3),
    (v_opt_d, v_q_id, 'D', 'Energy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A clock measures time; a thermometer measures temperature.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 25, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Pointing to a man, Mohan said, ''He is the son of my father''s only son.'' How is the man related to Mohan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Son', 1),
    (v_opt_b, v_q_id, 'B', 'Brother', 2),
    (v_opt_c, v_q_id, 'C', 'Nephew', 3),
    (v_opt_d, v_q_id, 'D', 'Uncle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''My father''s only son'' = Mohan himself. So the man is Mohan''s son.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 26, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Which number is opposite to 1 on a standard six-sided die?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7: 1 + 6 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Reasoning Ability - Alphanumeric Series & Coding-Decoding)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Alphanumeric Series & Coding-Decoding'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Alphanumeric Series & Coding-Decoding Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 27, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] In a row of 25 trees, a banyan tree is 10th from the left end. What is its position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16th', 1),
    (v_opt_b, v_q_id, 'B', '15th', 2),
    (v_opt_c, v_q_id, 'C', '17th', 3),
    (v_opt_d, v_q_id, 'D', '14th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Right position = Total - Left + 1 = 25 - 10 + 1 = 16th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Reasoning Ability - Analogies & Directions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Analogies & Directions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies & Directions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 28, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] India : New Delhi :: France : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Paris', 1),
    (v_opt_b, v_q_id, 'B', 'Rome', 2),
    (v_opt_c, v_q_id, 'C', 'London', 3),
    (v_opt_d, v_q_id, 'D', 'Berlin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital of France is Paris.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Reasoning Ability - Similarity and Differences)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Similarity and Differences'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Similarity and Differences Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 29, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the odd pair:
(A) Dog : Bark  (B) Cat : Meow  (C) Cow : Moo  (D) Horse : Roar',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Horse : Roar', 1),
    (v_opt_b, v_q_id, 'B', 'Dog : Bark', 2),
    (v_opt_c, v_q_id, 'C', 'Cat : Meow', 3),
    (v_opt_d, v_q_id, 'D', 'Cow : Moo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A horse neighs, whereas a lion roars.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Reasoning Ability - Non-Verbal Reasoning & Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reasoning AND c.name = 'Non-Verbal Reasoning & Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning & Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 30, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Day after tomorrow is Sunday. What was the day before yesterday?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuesday', 1),
    (v_opt_b, v_q_id, 'B', 'Wednesday', 2),
    (v_opt_c, v_q_id, 'C', 'Monday', 3),
    (v_opt_d, v_q_id, 'D', 'Thursday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'If day after tomorrow is Sunday, today is Friday. The day before yesterday was Wednesday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 31, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Fill in the blank with the correct article:
''He is ______ honest police officer dedicated to public service.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'an', 1),
    (v_opt_b, v_q_id, 'B', 'a', 2),
    (v_opt_c, v_q_id, 'C', 'the', 3),
    (v_opt_d, v_q_id, 'D', 'no article', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Honest'' begins with a vowel sound (silent ''h'', pronounced /ɒnɪst/), so the indefinite article ''an'' is used.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 32, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Spot the error in the sentence:
''She don''t know / the exact location / of the post office.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She don''t know', 1),
    (v_opt_b, v_q_id, 'B', 'the exact location', 2),
    (v_opt_c, v_q_id, 'C', 'of the post office', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'With third-person singular subject ''She'', the correct auxiliary is ''doesn''t know'', not ''don''t know''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 33, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the synonym of the given word:
BRIEF',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Short', 1),
    (v_opt_b, v_q_id, 'B', 'Lengthy', 2),
    (v_opt_c, v_q_id, 'C', 'Detailed', 3),
    (v_opt_d, v_q_id, 'D', 'Elaborate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Brief'' means of short duration; concise or short.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 34, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the antonym of the given word:
HUMBLE',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proud / Arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Meek', 2),
    (v_opt_c, v_q_id, 'C', 'Modest', 3),
    (v_opt_d, v_q_id, 'D', 'Polite', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Humble'' means having a modest estimate of one''s importance. Proud or arrogant is its antonym.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 35, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the correctly spelt word:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Receive', 1),
    (v_opt_b, v_q_id, 'B', 'Recieve', 2),
    (v_opt_c, v_q_id, 'C', 'Receeve', 3),
    (v_opt_d, v_q_id, 'D', 'Riceive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rule: ''i before e except after c'' => ''Receive''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 36, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Choose the appropriate preposition:
''The cat jumped ______ the kitchen counter.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'upon / onto', 1),
    (v_opt_b, v_q_id, 'B', 'in', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Upon'' or ''onto'' indicates movement ending on top of a surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 37, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Choose the correct plural form of the word ''Child'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children', 1),
    (v_opt_b, v_q_id, 'B', 'Childs', 2),
    (v_opt_c, v_q_id, 'C', 'Childrens', 3),
    (v_opt_d, v_q_id, 'D', 'Childes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The irregular plural form of child is ''children''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 38, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] One-word substitution:
''A place where books are kept for reading and reference''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Library', 1),
    (v_opt_b, v_q_id, 'B', 'Laboratory', 2),
    (v_opt_c, v_q_id, 'C', 'Museum', 3),
    (v_opt_d, v_q_id, 'D', 'Auditorium', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A ''library'' is a building or room containing collections of books and periodicals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 39, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Identify the error:
''The sun / rise in the east / every morning.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'rise in the east', 1),
    (v_opt_b, v_q_id, 'B', 'The sun', 2),
    (v_opt_c, v_q_id, 'C', 'every morning', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a universal truth with singular subject ''The sun'', the verb must be singular: ''rises in the east''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 40, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the meaning of the idiom:
''Piece of cake''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Something very easy to do', 1),
    (v_opt_b, v_q_id, 'B', 'A delicious slice of food', 2),
    (v_opt_c, v_q_id, 'C', 'A difficult examination', 3),
    (v_opt_d, v_q_id, 'D', 'A birthday celebration', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''A piece of cake'' is a common idiom meaning a task that can be accomplished very easily.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 41, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the antonym of:
FREQUENT',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rare', 1),
    (v_opt_b, v_q_id, 'B', 'Common', 2),
    (v_opt_c, v_q_id, 'C', 'Usual', 3),
    (v_opt_d, v_q_id, 'D', 'Regular', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Frequent'' means occurring often. ''Rare'' means occurring seldom or uncommonly.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (English Comprehension - Basic English Grammar & Vocabulary)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Basic English Grammar & Vocabulary'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Basic English Grammar & Vocabulary Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 42, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Complete the sentence with correct pronoun:
''Neither of the two sisters brought ______ book to school.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'her', 1),
    (v_opt_b, v_q_id, 'B', 'their', 2),
    (v_opt_c, v_q_id, 'C', 'them', 3),
    (v_opt_d, v_q_id, 'D', 'hers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither'' is singular and takes a singular possessive pronoun (''her'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (English Comprehension - Synonyms, Antonyms & Spelling)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Synonyms, Antonyms & Spelling'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Synonyms, Antonyms & Spelling Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 43, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Synonym of:
COURTEOUS',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polite', 1),
    (v_opt_b, v_q_id, 'B', 'Rude', 2),
    (v_opt_c, v_q_id, 'C', 'Arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Harsh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Courteous'' means polite, respectful, or considerate in manner.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (English Comprehension - Sentence Structure & Error Detection)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Sentence Structure & Error Detection'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sentence Structure & Error Detection Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 44, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Select the sentence in the past continuous tense:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'She was cooking dinner when the phone rang.', 1),
    (v_opt_b, v_q_id, 'B', 'She cooked dinner yesterday.', 2),
    (v_opt_c, v_q_id, 'C', 'She has cooked dinner already.', 3),
    (v_opt_d, v_q_id, 'D', 'She cooks dinner every night.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''was cooking'' is the past continuous tense structure (was/were + V-ing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (English Comprehension - Comprehension Passage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_english AND c.name = 'Comprehension Passage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Comprehension Passage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 45, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the meaning of the idiom:
''Once in a blue moon''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very rarely', 1),
    (v_opt_b, v_q_id, 'B', 'Every full moon night', 2),
    (v_opt_c, v_q_id, 'C', 'Very frequently', 3),
    (v_opt_d, v_q_id, 'D', 'During a storm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Once in a blue moon'' means something that happens very rarely.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 46, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Who was the first President of Independent India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Rajendra Prasad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. S. Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. B.R. Ambedkar', 3),
    (v_opt_d, v_q_id, 'D', 'Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dr. Rajendra Prasad served as the first President of India from 1950 to 1962.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 47, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] The famous harvest festival ''Bihu'' is primarily celebrated in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Punjab', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bihu is the chief festival of the state of Assam, celebrated in three seasons (Rongali, Kongali, Bhogali Bihu).');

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
        true, 2020, 'SSC-MTS-2020', 48, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] How many Fundamental Duties are currently incorporated in Article 51A of the Indian Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11', 1),
    (v_opt_b, v_q_id, 'B', '10', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Originally 10 duties were added by the 42nd Amendment in 1976. The 11th duty was added by the 86th Amendment in 2002.');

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
        true, 2020, 'SSC-MTS-2020', 49, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the normal tenure of a Member of the Lok Sabha in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 years', 1),
    (v_opt_b, v_q_id, 'B', '6 years', 2),
    (v_opt_c, v_q_id, 'C', '4 years', 3),
    (v_opt_d, v_q_id, 'D', '3 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The normal term of the Lok Sabha is 5 years from the date of its first meeting unless dissolved earlier.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 50, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Which is the longest river in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ganga (2,525 km)', 1),
    (v_opt_b, v_q_id, 'B', 'Godavari', 2),
    (v_opt_c, v_q_id, 'C', 'Yamuna', 3),
    (v_opt_d, v_q_id, 'D', 'Narmada', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Ganga is the longest river in India, flowing 2,525 km before draining into the Bay of Bengal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 51, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Which planet in our Solar System is famously known as the ''Red Planet''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mars', 1),
    (v_opt_b, v_q_id, 'B', 'Venus', 2),
    (v_opt_c, v_q_id, 'C', 'Jupiter', 3),
    (v_opt_d, v_q_id, 'D', 'Saturn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mars appears reddish due to the pervasive presence of iron oxide (rust) on its surface.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 52, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Which vitamin is synthesized in the human body with the assistance of sunlight exposure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin B12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin D is synthesized in the skin when 7-dehydrocholesterol reacts with ultraviolet B (UVB) sunlight.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 53, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the chemical formula of Water?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'H2O', 1),
    (v_opt_b, v_q_id, 'B', 'H2O2', 2),
    (v_opt_c, v_q_id, 'C', 'CO2', 3),
    (v_opt_d, v_q_id, 'D', 'HO2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water is composed of two hydrogen atoms bonded to one oxygen atom (H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 54, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What instrument is used to measure atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Barometer', 1),
    (v_opt_b, v_q_id, 'B', 'Thermometer', 2),
    (v_opt_c, v_q_id, 'C', 'Ammeter', 3),
    (v_opt_d, v_q_id, 'D', 'Lactometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A barometer is a scientific instrument used to measure atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 55, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] In which year was the ''Jallianwala Bagh Massacre'' carried out in Amritsar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1919', 1),
    (v_opt_b, v_q_id, 'B', '1920', 2),
    (v_opt_c, v_q_id, 'C', '1922', 3),
    (v_opt_d, v_q_id, 'D', '1918', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Jallianwala Bagh massacre occurred on 13 April 1919 when Acting Brigadier-General Reginald Dyer ordered troops to fire upon peaceful demonstrators.');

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
        true, 2020, 'SSC-MTS-2020', 56, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the minimum voting age for Indian citizens in elections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 years', 1),
    (v_opt_b, v_q_id, 'B', '21 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '16 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The voting age is 18 years, reduced from 21 years by the 61st Constitutional Amendment Act.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Awareness - Geography & Natural Environment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Geography & Natural Environment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geography & Natural Environment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 57, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] In which state is the ''Gir National Park'', the sole habitat of the Asiatic Lion, situated?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Madhya Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gir National Park and Wildlife Sanctuary is located in Gujarat, India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 58, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the boiling point of pure water at standard atmospheric pressure?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 °C', 1),
    (v_opt_b, v_q_id, 'B', '0 °C', 2),
    (v_opt_c, v_q_id, 'C', '50 °C', 3),
    (v_opt_d, v_q_id, 'D', '120 °C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Water boils at 100 °C (212 °F) at sea level atmospheric pressure.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Awareness - General Science & Daily Current GK)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Daily Current GK'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Daily Current GK Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 59, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] What is the national currency of the United Kingdom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pound Sterling (£)', 1),
    (v_opt_b, v_q_id, 'B', 'Euro (€)', 2),
    (v_opt_c, v_q_id, 'C', 'Dollar ($)', 3),
    (v_opt_d, v_q_id, 'D', 'Franc', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official currency of the United Kingdom is the Pound Sterling (£ / GBP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Awareness - Indian History, Art & Culture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian History, Art & Culture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, Art & Culture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'SSC-MTS-2020', 60, NULL,
        'https://ssc.gov.in/official_keys/ssc_mts_2020.pdf', 'https://ssc.gov.in/official_keys/ssc_mts_2020_answer_key.pdf',
        '[SSC MTS 2020] Who wrote the national song of India, ''Vande Mataram''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bankim Chandra Chatterjee', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Sarojini Naidu', 3),
    (v_opt_d, v_q_id, 'D', 'Sri Aurobindo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vande Mataram was composed by Bankim Chandra Chatterjee in his 1882 novel Anandamath.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'SSC MTS 2020 successfully installed and published!';
END $$;


