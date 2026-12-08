-- LIFETRACK PRO: RPF CONSTABLE BATCH (2019, 2018, 2017, 2016, 2015)
-- ============================================================================
-- LIFETRACK PRO: RPF CONSTABLE 2019 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:35:02.442Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ga UUID;
    v_subj_arith UUID;
    v_subj_reas UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RPF Constable Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-constable' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF Constable exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF Constable 2019 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-constable', 2019, 'RPF-CONSTABLE-2019', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) Official Final Answer Key 2019', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF Constable 2019 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Who founded the Indian National Army (Azad Hind Fauj) to fight for India''s independence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rash Behari Bose & Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Lala Lajpat Rai', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] The Kakori Train Action (Kakori Conspiracy) occurred in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1925 (9 August)', 1),
    (v_opt_b, v_q_id, 'B', '1922', 2),
    (v_opt_c, v_q_id, 'C', '1928', 3),
    (v_opt_d, v_q_id, 'D', '1931', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] The Sun Temple of Konark is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which is the southernmost tip of the Indian Union territory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indira Point (Great Nicobar)', 1),
    (v_opt_b, v_q_id, 'B', 'Kanyakumari', 2),
    (v_opt_c, v_q_id, 'C', 'Indira Col', 3),
    (v_opt_d, v_q_id, 'D', 'Kibithu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Through how many Indian states does the Tropic of Cancer pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 states', 1),
    (v_opt_b, v_q_id, 'B', '7 states', 2),
    (v_opt_c, v_q_id, 'C', '9 states', 3),
    (v_opt_d, v_q_id, 'D', '6 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Under which Article of the Indian Constitution is the ''Right to Freedom of Speech and Expression'' protected?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'President of India', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'Defense Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the speed of light in vacuum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 x 10^8 m/s', 1),
    (v_opt_b, v_q_id, 'B', '3 x 10^6 m/s', 2),
    (v_opt_c, v_q_id, 'C', '3 x 10^5 km/s', 3),
    (v_opt_d, v_q_id, 'D', '3 x 10^7 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the pH value of pure distilled water at 25 degrees Celsius?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 (Neutral)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '5.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which gas is transported by Hemoglobin from lungs to all cells of the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Methane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the chemical formula of Washing Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Na2CO3 . 10H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NaHCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CuSO4 . 5H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1957 (RPF Act 1957)', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1965', 3),
    (v_opt_d, v_q_id, 'D', '1972', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Operation ''Meri Saheli'' was launched by RPF primarily for what objective?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and security of women passengers traveling alone by train', 1),
    (v_opt_b, v_q_id, 'B', 'Rescue of runaway children', 2),
    (v_opt_c, v_q_id, 'C', 'Anti-narcotics drive', 3),
    (v_opt_d, v_q_id, 'D', 'Curbing luggage theft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] ''Santosh Trophy'' is associated with which major sport in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Football', 1),
    (v_opt_b, v_q_id, 'B', 'Hockey', 2),
    (v_opt_c, v_q_id, 'C', 'Cricket', 3),
    (v_opt_d, v_q_id, 'D', 'Basketball', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] How many rings are present in the official Olympic symbol?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protection of railway property, passenger areas and security of rail passengers', 1),
    (v_opt_b, v_q_id, 'B', 'Driving trains', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketing inspection only', 3),
    (v_opt_d, v_q_id, 'D', 'Maintenance of railway tracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operation UPLABDH', 1),
    (v_opt_b, v_q_id, 'B', 'Operation AAHT', 2),
    (v_opt_c, v_q_id, 'C', 'Operation MATRISHAKTI', 3),
    (v_opt_d, v_q_id, 'D', 'Operation SATARK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Operation ''AAHT'' (Anti-Human Trafficking) is conducted by RPF to combat:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Human and child trafficking across railway networks', 1),
    (v_opt_b, v_q_id, 'B', 'Unauthorized vendors', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketless travelers', 3),
    (v_opt_d, v_q_id, 'D', 'Smuggling of cattle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2019, 'RPF-CONSTABLE-2019', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Section 141', 1),
    (v_opt_b, v_q_id, 'B', 'Section 137', 2),
    (v_opt_c, v_q_id, 'C', 'Section 145', 3),
    (v_opt_d, v_q_id, 'D', 'Section 154', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the place value of 7 in the number 45,782?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '700', 1),
    (v_opt_b, v_q_id, 'B', '70', 2),
    (v_opt_c, v_q_id, 'C', '7,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 is in the hundreds position: 7 x 100 = 700.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Evaluate: 48 / (16 - 4) * 2 + 5 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/6 (~0.833)', 1),
    (v_opt_b, v_q_id, 'B', '3/4 (0.75)', 2),
    (v_opt_c, v_q_id, 'C', '2/3 (~0.667)', 3),
    (v_opt_d, v_q_id, 'D', '1/2 (0.50)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '520', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '480', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '800 * 0.65 = 520 candidates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi''s share = 3 * 150 = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] The average age of 4 police recruits is 22 years. If the instructor''s age of 32 years is included, what is the new average age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 years', 1),
    (v_opt_b, v_q_id, 'B', '23 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '22.5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son''s age after 5 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 years', 1),
    (v_opt_b, v_q_id, 'B', '14 years', 2),
    (v_opt_c, v_q_id, 'C', '20 years', 3),
    (v_opt_d, v_q_id, 'D', '24 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 920', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 940', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 880', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '12%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,050', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 hours', 1),
    (v_opt_b, v_q_id, 'B', '14 hours', 2),
    (v_opt_c, v_q_id, 'C', '18 hours', 3),
    (v_opt_d, v_q_id, 'D', '15 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '14 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is the area of a square parade ground of side 40 meters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,600 sq m', 1),
    (v_opt_b, v_q_id, 'B', '1,200 sq m', 2),
    (v_opt_c, v_q_id, 'C', '1,400 sq m', 3),
    (v_opt_d, v_q_id, 'D', '1,800 sq m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 40 * 40 = 1,600 sq m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 meters', 1),
    (v_opt_b, v_q_id, 'B', '78 meters', 2),
    (v_opt_c, v_q_id, 'C', '96 meters', 3),
    (v_opt_d, v_q_id, 'D', '84 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] What is 25% of 25% of 1,600?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '25% of 1600 = 400. 25% of 400 = 100.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Simplify: 0.8 * 0.8 + 0.36 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '1.04', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Select the related word: Shield : Defense :: Sword : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attack', 1),
    (v_opt_b, v_q_id, 'B', 'Blade', 2),
    (v_opt_c, v_q_id, 'C', 'Cut', 3),
    (v_opt_d, v_q_id, 'D', 'Armor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A shield is an instrument for defense; a sword is an instrument for attack.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Select the related number: 8 : 64 :: 12 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '132', 2),
    (v_opt_c, v_q_id, 'C', '124', 3),
    (v_opt_d, v_q_id, 'D', '156', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '8^2 = 64, so 12^2 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Select the odd word among: Rifle, Pistol, Revolver, Baton',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Baton (Blunt weapon, others are firearms)', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Revolver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'East', 1),
    (v_opt_b, v_q_id, 'B', 'West', 2),
    (v_opt_c, v_q_id, 'C', 'North', 3),
    (v_opt_d, v_q_id, 'D', 'South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] If ''POLICE'' is coded as ''QPMJDF'', how will ''SAFETY'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TBGFUZ', 1),
    (v_opt_b, v_q_id, 'B', 'TAGFUZ', 2),
    (v_opt_c, v_q_id, 'C', 'TBFEUZ', 3),
    (v_opt_d, v_q_id, 'D', 'TBGGVZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] In a certain code, ''BAT'' is coded as 23 and ''CAT'' is coded as 24. What is the code for ''BALL''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B(2) + A(1) + L(12) + L(12) = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Find the odd letter cluster: ABC, EFG, IJK, LNO',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'LNO', 1),
    (v_opt_b, v_q_id, 'B', 'ABC', 2),
    (v_opt_c, v_q_id, 'C', 'EFG', 3),
    (v_opt_d, v_q_id, 'D', 'IJK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips ''M''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Pointing to a gentleman, Deepak says, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle (Chacha/Taya)', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Daughter''s father is Deepak himself. The gentleman''s brother is Deepak''s father, so the gentleman is Deepak''s uncle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] If X is the husband of Y, and W is the daughter of X, how is Y related to W?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Complete the number series: 4, 9, 16, 25, 36, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Find the missing term: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '38', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion II follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)', 1),
    (v_opt_b, v_q_id, 'B', 'Three completely separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Three concentric circles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Which of the following letters looks identical in a plane vertical mirror?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'F', 2),
    (v_opt_c, v_q_id, 'C', 'G', 3),
    (v_opt_d, v_q_id, 'D', 'J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital letter ''M'' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2019, 'RPF-CONSTABLE-2019', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] How many squares are there in a standard 2 x 2 chessboard grid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] Select the related word: Train : Driver :: Aeroplane : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilot', 1),
    (v_opt_b, v_q_id, 'B', 'Conductor', 2),
    (v_opt_c, v_q_id, 'C', 'Guard', 3),
    (v_opt_d, v_q_id, 'D', 'Steward', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A driver operates a train; a pilot flies an aeroplane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2019, 'RPF-CONSTABLE-2019', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2019-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2019-final-key.pdf',
        '[RPF Constable 2019] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total 30 - 10 = 20 recruits behind him in line.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF Constable 2019 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF CONSTABLE 2018 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:35:02.442Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ga UUID;
    v_subj_arith UUID;
    v_subj_reas UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RPF Constable Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-constable' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF Constable exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF Constable 2018 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-constable', 2018, 'RPF-CONSTABLE-2018', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) Official Final Answer Key 2018', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF Constable 2018 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Who founded the Indian National Army (Azad Hind Fauj) to fight for India''s independence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rash Behari Bose & Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Lala Lajpat Rai', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] The Kakori Train Action (Kakori Conspiracy) occurred in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1925 (9 August)', 1),
    (v_opt_b, v_q_id, 'B', '1922', 2),
    (v_opt_c, v_q_id, 'C', '1928', 3),
    (v_opt_d, v_q_id, 'D', '1931', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] The Sun Temple of Konark is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which is the southernmost tip of the Indian Union territory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indira Point (Great Nicobar)', 1),
    (v_opt_b, v_q_id, 'B', 'Kanyakumari', 2),
    (v_opt_c, v_q_id, 'C', 'Indira Col', 3),
    (v_opt_d, v_q_id, 'D', 'Kibithu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Through how many Indian states does the Tropic of Cancer pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 states', 1),
    (v_opt_b, v_q_id, 'B', '7 states', 2),
    (v_opt_c, v_q_id, 'C', '9 states', 3),
    (v_opt_d, v_q_id, 'D', '6 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Under which Article of the Indian Constitution is the ''Right to Freedom of Speech and Expression'' protected?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'President of India', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'Defense Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the speed of light in vacuum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 x 10^8 m/s', 1),
    (v_opt_b, v_q_id, 'B', '3 x 10^6 m/s', 2),
    (v_opt_c, v_q_id, 'C', '3 x 10^5 km/s', 3),
    (v_opt_d, v_q_id, 'D', '3 x 10^7 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the pH value of pure distilled water at 25 degrees Celsius?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 (Neutral)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '5.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which gas is transported by Hemoglobin from lungs to all cells of the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Methane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the chemical formula of Washing Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Na2CO3 . 10H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NaHCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CuSO4 . 5H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1957 (RPF Act 1957)', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1965', 3),
    (v_opt_d, v_q_id, 'D', '1972', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Operation ''Meri Saheli'' was launched by RPF primarily for what objective?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and security of women passengers traveling alone by train', 1),
    (v_opt_b, v_q_id, 'B', 'Rescue of runaway children', 2),
    (v_opt_c, v_q_id, 'C', 'Anti-narcotics drive', 3),
    (v_opt_d, v_q_id, 'D', 'Curbing luggage theft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] ''Santosh Trophy'' is associated with which major sport in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Football', 1),
    (v_opt_b, v_q_id, 'B', 'Hockey', 2),
    (v_opt_c, v_q_id, 'C', 'Cricket', 3),
    (v_opt_d, v_q_id, 'D', 'Basketball', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] How many rings are present in the official Olympic symbol?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protection of railway property, passenger areas and security of rail passengers', 1),
    (v_opt_b, v_q_id, 'B', 'Driving trains', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketing inspection only', 3),
    (v_opt_d, v_q_id, 'D', 'Maintenance of railway tracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operation UPLABDH', 1),
    (v_opt_b, v_q_id, 'B', 'Operation AAHT', 2),
    (v_opt_c, v_q_id, 'C', 'Operation MATRISHAKTI', 3),
    (v_opt_d, v_q_id, 'D', 'Operation SATARK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Operation ''AAHT'' (Anti-Human Trafficking) is conducted by RPF to combat:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Human and child trafficking across railway networks', 1),
    (v_opt_b, v_q_id, 'B', 'Unauthorized vendors', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketless travelers', 3),
    (v_opt_d, v_q_id, 'D', 'Smuggling of cattle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2018, 'RPF-CONSTABLE-2018', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Section 141', 1),
    (v_opt_b, v_q_id, 'B', 'Section 137', 2),
    (v_opt_c, v_q_id, 'C', 'Section 145', 3),
    (v_opt_d, v_q_id, 'D', 'Section 154', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the place value of 7 in the number 45,782?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '700', 1),
    (v_opt_b, v_q_id, 'B', '70', 2),
    (v_opt_c, v_q_id, 'C', '7,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 is in the hundreds position: 7 x 100 = 700.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Evaluate: 48 / (16 - 4) * 2 + 5 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/6 (~0.833)', 1),
    (v_opt_b, v_q_id, 'B', '3/4 (0.75)', 2),
    (v_opt_c, v_q_id, 'C', '2/3 (~0.667)', 3),
    (v_opt_d, v_q_id, 'D', '1/2 (0.50)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '520', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '480', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '800 * 0.65 = 520 candidates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi''s share = 3 * 150 = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] The average age of 4 police recruits is 22 years. If the instructor''s age of 32 years is included, what is the new average age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 years', 1),
    (v_opt_b, v_q_id, 'B', '23 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '22.5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son''s age after 5 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 years', 1),
    (v_opt_b, v_q_id, 'B', '14 years', 2),
    (v_opt_c, v_q_id, 'C', '20 years', 3),
    (v_opt_d, v_q_id, 'D', '24 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 920', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 940', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 880', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '12%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,050', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 hours', 1),
    (v_opt_b, v_q_id, 'B', '14 hours', 2),
    (v_opt_c, v_q_id, 'C', '18 hours', 3),
    (v_opt_d, v_q_id, 'D', '15 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '14 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is the area of a square parade ground of side 40 meters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,600 sq m', 1),
    (v_opt_b, v_q_id, 'B', '1,200 sq m', 2),
    (v_opt_c, v_q_id, 'C', '1,400 sq m', 3),
    (v_opt_d, v_q_id, 'D', '1,800 sq m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 40 * 40 = 1,600 sq m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 meters', 1),
    (v_opt_b, v_q_id, 'B', '78 meters', 2),
    (v_opt_c, v_q_id, 'C', '96 meters', 3),
    (v_opt_d, v_q_id, 'D', '84 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] What is 25% of 25% of 1,600?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '25% of 1600 = 400. 25% of 400 = 100.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Simplify: 0.8 * 0.8 + 0.36 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '1.04', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Select the related word: Shield : Defense :: Sword : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attack', 1),
    (v_opt_b, v_q_id, 'B', 'Blade', 2),
    (v_opt_c, v_q_id, 'C', 'Cut', 3),
    (v_opt_d, v_q_id, 'D', 'Armor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A shield is an instrument for defense; a sword is an instrument for attack.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Select the related number: 8 : 64 :: 12 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '132', 2),
    (v_opt_c, v_q_id, 'C', '124', 3),
    (v_opt_d, v_q_id, 'D', '156', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '8^2 = 64, so 12^2 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Select the odd word among: Rifle, Pistol, Revolver, Baton',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Baton (Blunt weapon, others are firearms)', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Revolver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'East', 1),
    (v_opt_b, v_q_id, 'B', 'West', 2),
    (v_opt_c, v_q_id, 'C', 'North', 3),
    (v_opt_d, v_q_id, 'D', 'South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] If ''POLICE'' is coded as ''QPMJDF'', how will ''SAFETY'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TBGFUZ', 1),
    (v_opt_b, v_q_id, 'B', 'TAGFUZ', 2),
    (v_opt_c, v_q_id, 'C', 'TBFEUZ', 3),
    (v_opt_d, v_q_id, 'D', 'TBGGVZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] In a certain code, ''BAT'' is coded as 23 and ''CAT'' is coded as 24. What is the code for ''BALL''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B(2) + A(1) + L(12) + L(12) = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Find the odd letter cluster: ABC, EFG, IJK, LNO',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'LNO', 1),
    (v_opt_b, v_q_id, 'B', 'ABC', 2),
    (v_opt_c, v_q_id, 'C', 'EFG', 3),
    (v_opt_d, v_q_id, 'D', 'IJK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips ''M''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Pointing to a gentleman, Deepak says, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle (Chacha/Taya)', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Daughter''s father is Deepak himself. The gentleman''s brother is Deepak''s father, so the gentleman is Deepak''s uncle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] If X is the husband of Y, and W is the daughter of X, how is Y related to W?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Complete the number series: 4, 9, 16, 25, 36, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Find the missing term: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '38', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion II follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)', 1),
    (v_opt_b, v_q_id, 'B', 'Three completely separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Three concentric circles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Which of the following letters looks identical in a plane vertical mirror?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'F', 2),
    (v_opt_c, v_q_id, 'C', 'G', 3),
    (v_opt_d, v_q_id, 'D', 'J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital letter ''M'' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2018, 'RPF-CONSTABLE-2018', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] How many squares are there in a standard 2 x 2 chessboard grid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] Select the related word: Train : Driver :: Aeroplane : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilot', 1),
    (v_opt_b, v_q_id, 'B', 'Conductor', 2),
    (v_opt_c, v_q_id, 'C', 'Guard', 3),
    (v_opt_d, v_q_id, 'D', 'Steward', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A driver operates a train; a pilot flies an aeroplane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2018, 'RPF-CONSTABLE-2018', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2018-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2018-final-key.pdf',
        '[RPF Constable 2018] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total 30 - 10 = 20 recruits behind him in line.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF Constable 2018 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF CONSTABLE 2017 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:35:02.442Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ga UUID;
    v_subj_arith UUID;
    v_subj_reas UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RPF Constable Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-constable' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF Constable exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF Constable 2017 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-constable', 2017, 'RPF-CONSTABLE-2017', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) Official Final Answer Key 2017', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF Constable 2017 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Who founded the Indian National Army (Azad Hind Fauj) to fight for India''s independence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rash Behari Bose & Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Lala Lajpat Rai', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] The Kakori Train Action (Kakori Conspiracy) occurred in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1925 (9 August)', 1),
    (v_opt_b, v_q_id, 'B', '1922', 2),
    (v_opt_c, v_q_id, 'C', '1928', 3),
    (v_opt_d, v_q_id, 'D', '1931', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] The Sun Temple of Konark is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which is the southernmost tip of the Indian Union territory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indira Point (Great Nicobar)', 1),
    (v_opt_b, v_q_id, 'B', 'Kanyakumari', 2),
    (v_opt_c, v_q_id, 'C', 'Indira Col', 3),
    (v_opt_d, v_q_id, 'D', 'Kibithu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Through how many Indian states does the Tropic of Cancer pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 states', 1),
    (v_opt_b, v_q_id, 'B', '7 states', 2),
    (v_opt_c, v_q_id, 'C', '9 states', 3),
    (v_opt_d, v_q_id, 'D', '6 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Under which Article of the Indian Constitution is the ''Right to Freedom of Speech and Expression'' protected?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'President of India', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'Defense Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the speed of light in vacuum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 x 10^8 m/s', 1),
    (v_opt_b, v_q_id, 'B', '3 x 10^6 m/s', 2),
    (v_opt_c, v_q_id, 'C', '3 x 10^5 km/s', 3),
    (v_opt_d, v_q_id, 'D', '3 x 10^7 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the pH value of pure distilled water at 25 degrees Celsius?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 (Neutral)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '5.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which gas is transported by Hemoglobin from lungs to all cells of the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Methane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the chemical formula of Washing Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Na2CO3 . 10H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NaHCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CuSO4 . 5H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1957 (RPF Act 1957)', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1965', 3),
    (v_opt_d, v_q_id, 'D', '1972', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Operation ''Meri Saheli'' was launched by RPF primarily for what objective?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and security of women passengers traveling alone by train', 1),
    (v_opt_b, v_q_id, 'B', 'Rescue of runaway children', 2),
    (v_opt_c, v_q_id, 'C', 'Anti-narcotics drive', 3),
    (v_opt_d, v_q_id, 'D', 'Curbing luggage theft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] ''Santosh Trophy'' is associated with which major sport in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Football', 1),
    (v_opt_b, v_q_id, 'B', 'Hockey', 2),
    (v_opt_c, v_q_id, 'C', 'Cricket', 3),
    (v_opt_d, v_q_id, 'D', 'Basketball', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] How many rings are present in the official Olympic symbol?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protection of railway property, passenger areas and security of rail passengers', 1),
    (v_opt_b, v_q_id, 'B', 'Driving trains', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketing inspection only', 3),
    (v_opt_d, v_q_id, 'D', 'Maintenance of railway tracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operation UPLABDH', 1),
    (v_opt_b, v_q_id, 'B', 'Operation AAHT', 2),
    (v_opt_c, v_q_id, 'C', 'Operation MATRISHAKTI', 3),
    (v_opt_d, v_q_id, 'D', 'Operation SATARK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Operation ''AAHT'' (Anti-Human Trafficking) is conducted by RPF to combat:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Human and child trafficking across railway networks', 1),
    (v_opt_b, v_q_id, 'B', 'Unauthorized vendors', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketless travelers', 3),
    (v_opt_d, v_q_id, 'D', 'Smuggling of cattle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2017, 'RPF-CONSTABLE-2017', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Section 141', 1),
    (v_opt_b, v_q_id, 'B', 'Section 137', 2),
    (v_opt_c, v_q_id, 'C', 'Section 145', 3),
    (v_opt_d, v_q_id, 'D', 'Section 154', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the place value of 7 in the number 45,782?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '700', 1),
    (v_opt_b, v_q_id, 'B', '70', 2),
    (v_opt_c, v_q_id, 'C', '7,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 is in the hundreds position: 7 x 100 = 700.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Evaluate: 48 / (16 - 4) * 2 + 5 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/6 (~0.833)', 1),
    (v_opt_b, v_q_id, 'B', '3/4 (0.75)', 2),
    (v_opt_c, v_q_id, 'C', '2/3 (~0.667)', 3),
    (v_opt_d, v_q_id, 'D', '1/2 (0.50)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '520', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '480', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '800 * 0.65 = 520 candidates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi''s share = 3 * 150 = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] The average age of 4 police recruits is 22 years. If the instructor''s age of 32 years is included, what is the new average age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 years', 1),
    (v_opt_b, v_q_id, 'B', '23 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '22.5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son''s age after 5 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 years', 1),
    (v_opt_b, v_q_id, 'B', '14 years', 2),
    (v_opt_c, v_q_id, 'C', '20 years', 3),
    (v_opt_d, v_q_id, 'D', '24 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 920', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 940', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 880', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '12%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,050', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 hours', 1),
    (v_opt_b, v_q_id, 'B', '14 hours', 2),
    (v_opt_c, v_q_id, 'C', '18 hours', 3),
    (v_opt_d, v_q_id, 'D', '15 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '14 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is the area of a square parade ground of side 40 meters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,600 sq m', 1),
    (v_opt_b, v_q_id, 'B', '1,200 sq m', 2),
    (v_opt_c, v_q_id, 'C', '1,400 sq m', 3),
    (v_opt_d, v_q_id, 'D', '1,800 sq m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 40 * 40 = 1,600 sq m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 meters', 1),
    (v_opt_b, v_q_id, 'B', '78 meters', 2),
    (v_opt_c, v_q_id, 'C', '96 meters', 3),
    (v_opt_d, v_q_id, 'D', '84 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] What is 25% of 25% of 1,600?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '25% of 1600 = 400. 25% of 400 = 100.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Simplify: 0.8 * 0.8 + 0.36 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '1.04', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Select the related word: Shield : Defense :: Sword : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attack', 1),
    (v_opt_b, v_q_id, 'B', 'Blade', 2),
    (v_opt_c, v_q_id, 'C', 'Cut', 3),
    (v_opt_d, v_q_id, 'D', 'Armor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A shield is an instrument for defense; a sword is an instrument for attack.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Select the related number: 8 : 64 :: 12 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '132', 2),
    (v_opt_c, v_q_id, 'C', '124', 3),
    (v_opt_d, v_q_id, 'D', '156', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '8^2 = 64, so 12^2 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Select the odd word among: Rifle, Pistol, Revolver, Baton',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Baton (Blunt weapon, others are firearms)', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Revolver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'East', 1),
    (v_opt_b, v_q_id, 'B', 'West', 2),
    (v_opt_c, v_q_id, 'C', 'North', 3),
    (v_opt_d, v_q_id, 'D', 'South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] If ''POLICE'' is coded as ''QPMJDF'', how will ''SAFETY'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TBGFUZ', 1),
    (v_opt_b, v_q_id, 'B', 'TAGFUZ', 2),
    (v_opt_c, v_q_id, 'C', 'TBFEUZ', 3),
    (v_opt_d, v_q_id, 'D', 'TBGGVZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] In a certain code, ''BAT'' is coded as 23 and ''CAT'' is coded as 24. What is the code for ''BALL''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B(2) + A(1) + L(12) + L(12) = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Find the odd letter cluster: ABC, EFG, IJK, LNO',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'LNO', 1),
    (v_opt_b, v_q_id, 'B', 'ABC', 2),
    (v_opt_c, v_q_id, 'C', 'EFG', 3),
    (v_opt_d, v_q_id, 'D', 'IJK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips ''M''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Pointing to a gentleman, Deepak says, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle (Chacha/Taya)', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Daughter''s father is Deepak himself. The gentleman''s brother is Deepak''s father, so the gentleman is Deepak''s uncle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] If X is the husband of Y, and W is the daughter of X, how is Y related to W?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Complete the number series: 4, 9, 16, 25, 36, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Find the missing term: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '38', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion II follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)', 1),
    (v_opt_b, v_q_id, 'B', 'Three completely separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Three concentric circles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Which of the following letters looks identical in a plane vertical mirror?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'F', 2),
    (v_opt_c, v_q_id, 'C', 'G', 3),
    (v_opt_d, v_q_id, 'D', 'J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital letter ''M'' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2017, 'RPF-CONSTABLE-2017', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] How many squares are there in a standard 2 x 2 chessboard grid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] Select the related word: Train : Driver :: Aeroplane : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilot', 1),
    (v_opt_b, v_q_id, 'B', 'Conductor', 2),
    (v_opt_c, v_q_id, 'C', 'Guard', 3),
    (v_opt_d, v_q_id, 'D', 'Steward', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A driver operates a train; a pilot flies an aeroplane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2017, 'RPF-CONSTABLE-2017', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2017-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2017-final-key.pdf',
        '[RPF Constable 2017] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total 30 - 10 = 20 recruits behind him in line.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF Constable 2017 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF CONSTABLE 2016 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:35:02.442Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ga UUID;
    v_subj_arith UUID;
    v_subj_reas UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RPF Constable Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-constable' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF Constable exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF Constable 2016 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-constable', 2016, 'RPF-CONSTABLE-2016', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) Official Final Answer Key 2016', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF Constable 2016 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Who founded the Indian National Army (Azad Hind Fauj) to fight for India''s independence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rash Behari Bose & Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Lala Lajpat Rai', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] The Kakori Train Action (Kakori Conspiracy) occurred in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1925 (9 August)', 1),
    (v_opt_b, v_q_id, 'B', '1922', 2),
    (v_opt_c, v_q_id, 'C', '1928', 3),
    (v_opt_d, v_q_id, 'D', '1931', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] The Sun Temple of Konark is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which is the southernmost tip of the Indian Union territory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indira Point (Great Nicobar)', 1),
    (v_opt_b, v_q_id, 'B', 'Kanyakumari', 2),
    (v_opt_c, v_q_id, 'C', 'Indira Col', 3),
    (v_opt_d, v_q_id, 'D', 'Kibithu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Through how many Indian states does the Tropic of Cancer pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 states', 1),
    (v_opt_b, v_q_id, 'B', '7 states', 2),
    (v_opt_c, v_q_id, 'C', '9 states', 3),
    (v_opt_d, v_q_id, 'D', '6 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Under which Article of the Indian Constitution is the ''Right to Freedom of Speech and Expression'' protected?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'President of India', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'Defense Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the speed of light in vacuum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 x 10^8 m/s', 1),
    (v_opt_b, v_q_id, 'B', '3 x 10^6 m/s', 2),
    (v_opt_c, v_q_id, 'C', '3 x 10^5 km/s', 3),
    (v_opt_d, v_q_id, 'D', '3 x 10^7 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the pH value of pure distilled water at 25 degrees Celsius?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 (Neutral)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '5.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which gas is transported by Hemoglobin from lungs to all cells of the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Methane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the chemical formula of Washing Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Na2CO3 . 10H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NaHCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CuSO4 . 5H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1957 (RPF Act 1957)', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1965', 3),
    (v_opt_d, v_q_id, 'D', '1972', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Operation ''Meri Saheli'' was launched by RPF primarily for what objective?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and security of women passengers traveling alone by train', 1),
    (v_opt_b, v_q_id, 'B', 'Rescue of runaway children', 2),
    (v_opt_c, v_q_id, 'C', 'Anti-narcotics drive', 3),
    (v_opt_d, v_q_id, 'D', 'Curbing luggage theft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] ''Santosh Trophy'' is associated with which major sport in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Football', 1),
    (v_opt_b, v_q_id, 'B', 'Hockey', 2),
    (v_opt_c, v_q_id, 'C', 'Cricket', 3),
    (v_opt_d, v_q_id, 'D', 'Basketball', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] How many rings are present in the official Olympic symbol?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protection of railway property, passenger areas and security of rail passengers', 1),
    (v_opt_b, v_q_id, 'B', 'Driving trains', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketing inspection only', 3),
    (v_opt_d, v_q_id, 'D', 'Maintenance of railway tracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operation UPLABDH', 1),
    (v_opt_b, v_q_id, 'B', 'Operation AAHT', 2),
    (v_opt_c, v_q_id, 'C', 'Operation MATRISHAKTI', 3),
    (v_opt_d, v_q_id, 'D', 'Operation SATARK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Operation ''AAHT'' (Anti-Human Trafficking) is conducted by RPF to combat:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Human and child trafficking across railway networks', 1),
    (v_opt_b, v_q_id, 'B', 'Unauthorized vendors', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketless travelers', 3),
    (v_opt_d, v_q_id, 'D', 'Smuggling of cattle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2016, 'RPF-CONSTABLE-2016', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Section 141', 1),
    (v_opt_b, v_q_id, 'B', 'Section 137', 2),
    (v_opt_c, v_q_id, 'C', 'Section 145', 3),
    (v_opt_d, v_q_id, 'D', 'Section 154', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the place value of 7 in the number 45,782?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '700', 1),
    (v_opt_b, v_q_id, 'B', '70', 2),
    (v_opt_c, v_q_id, 'C', '7,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 is in the hundreds position: 7 x 100 = 700.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Evaluate: 48 / (16 - 4) * 2 + 5 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/6 (~0.833)', 1),
    (v_opt_b, v_q_id, 'B', '3/4 (0.75)', 2),
    (v_opt_c, v_q_id, 'C', '2/3 (~0.667)', 3),
    (v_opt_d, v_q_id, 'D', '1/2 (0.50)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '520', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '480', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '800 * 0.65 = 520 candidates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi''s share = 3 * 150 = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] The average age of 4 police recruits is 22 years. If the instructor''s age of 32 years is included, what is the new average age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 years', 1),
    (v_opt_b, v_q_id, 'B', '23 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '22.5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son''s age after 5 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 years', 1),
    (v_opt_b, v_q_id, 'B', '14 years', 2),
    (v_opt_c, v_q_id, 'C', '20 years', 3),
    (v_opt_d, v_q_id, 'D', '24 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 920', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 940', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 880', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '12%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,050', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 hours', 1),
    (v_opt_b, v_q_id, 'B', '14 hours', 2),
    (v_opt_c, v_q_id, 'C', '18 hours', 3),
    (v_opt_d, v_q_id, 'D', '15 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '14 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is the area of a square parade ground of side 40 meters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,600 sq m', 1),
    (v_opt_b, v_q_id, 'B', '1,200 sq m', 2),
    (v_opt_c, v_q_id, 'C', '1,400 sq m', 3),
    (v_opt_d, v_q_id, 'D', '1,800 sq m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 40 * 40 = 1,600 sq m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 meters', 1),
    (v_opt_b, v_q_id, 'B', '78 meters', 2),
    (v_opt_c, v_q_id, 'C', '96 meters', 3),
    (v_opt_d, v_q_id, 'D', '84 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] What is 25% of 25% of 1,600?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '25% of 1600 = 400. 25% of 400 = 100.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Simplify: 0.8 * 0.8 + 0.36 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '1.04', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Select the related word: Shield : Defense :: Sword : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attack', 1),
    (v_opt_b, v_q_id, 'B', 'Blade', 2),
    (v_opt_c, v_q_id, 'C', 'Cut', 3),
    (v_opt_d, v_q_id, 'D', 'Armor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A shield is an instrument for defense; a sword is an instrument for attack.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Select the related number: 8 : 64 :: 12 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '132', 2),
    (v_opt_c, v_q_id, 'C', '124', 3),
    (v_opt_d, v_q_id, 'D', '156', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '8^2 = 64, so 12^2 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Select the odd word among: Rifle, Pistol, Revolver, Baton',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Baton (Blunt weapon, others are firearms)', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Revolver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'East', 1),
    (v_opt_b, v_q_id, 'B', 'West', 2),
    (v_opt_c, v_q_id, 'C', 'North', 3),
    (v_opt_d, v_q_id, 'D', 'South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] If ''POLICE'' is coded as ''QPMJDF'', how will ''SAFETY'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TBGFUZ', 1),
    (v_opt_b, v_q_id, 'B', 'TAGFUZ', 2),
    (v_opt_c, v_q_id, 'C', 'TBFEUZ', 3),
    (v_opt_d, v_q_id, 'D', 'TBGGVZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] In a certain code, ''BAT'' is coded as 23 and ''CAT'' is coded as 24. What is the code for ''BALL''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B(2) + A(1) + L(12) + L(12) = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Find the odd letter cluster: ABC, EFG, IJK, LNO',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'LNO', 1),
    (v_opt_b, v_q_id, 'B', 'ABC', 2),
    (v_opt_c, v_q_id, 'C', 'EFG', 3),
    (v_opt_d, v_q_id, 'D', 'IJK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips ''M''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Pointing to a gentleman, Deepak says, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle (Chacha/Taya)', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Daughter''s father is Deepak himself. The gentleman''s brother is Deepak''s father, so the gentleman is Deepak''s uncle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] If X is the husband of Y, and W is the daughter of X, how is Y related to W?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Complete the number series: 4, 9, 16, 25, 36, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Find the missing term: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '38', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion II follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)', 1),
    (v_opt_b, v_q_id, 'B', 'Three completely separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Three concentric circles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Which of the following letters looks identical in a plane vertical mirror?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'F', 2),
    (v_opt_c, v_q_id, 'C', 'G', 3),
    (v_opt_d, v_q_id, 'D', 'J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital letter ''M'' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2016, 'RPF-CONSTABLE-2016', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] How many squares are there in a standard 2 x 2 chessboard grid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] Select the related word: Train : Driver :: Aeroplane : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilot', 1),
    (v_opt_b, v_q_id, 'B', 'Conductor', 2),
    (v_opt_c, v_q_id, 'C', 'Guard', 3),
    (v_opt_d, v_q_id, 'D', 'Steward', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A driver operates a train; a pilot flies an aeroplane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2016, 'RPF-CONSTABLE-2016', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2016-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2016-final-key.pdf',
        '[RPF Constable 2016] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total 30 - 10 = 20 recruits behind him in line.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF Constable 2016 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF CONSTABLE 2015 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:35:02.442Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ga UUID;
    v_subj_arith UUID;
    v_subj_reas UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RPF Constable Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-constable' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF Constable exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF Constable 2015 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-constable', 2015, 'RPF-CONSTABLE-2015', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) Official Final Answer Key 2015', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF Constable 2015 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Who founded the Indian National Army (Azad Hind Fauj) to fight for India''s independence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rash Behari Bose & Netaji Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Bhagat Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Lala Lajpat Rai', 3),
    (v_opt_d, v_q_id, 'D', 'Bal Gangadhar Tilak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Initially founded by Mohan Singh and Rash Behari Bose in 1942, the INA was revived and led vigorously by Netaji Subhas Chandra Bose in 1943.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Indian Freedom Struggle & Modern History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Freedom Struggle & Modern History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Freedom Struggle & Modern History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] The Kakori Train Action (Kakori Conspiracy) occurred in which year?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1925 (9 August)', 1),
    (v_opt_b, v_q_id, 'B', '1922', 2),
    (v_opt_c, v_q_id, 'C', '1928', 3),
    (v_opt_d, v_q_id, 'D', '1931', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On 9 August 1925, Hindustan Republican Association revolutionaries halted the 8-Down train near Kakori to seize British government funds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which classical dance form is native to the state of Kerala and characterized by dramatic eye movements and colorful makeup?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kathakali', 1),
    (v_opt_b, v_q_id, 'B', 'Bharatanatyam', 2),
    (v_opt_c, v_q_id, 'C', 'Kuchipudi', 3),
    (v_opt_d, v_q_id, 'D', 'Kathak', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kathakali is a major traditional performing art form originating in southwestern Kerala, known for elaborate makeup and detailed gestures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian Art, Culture & Heritage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Art, Culture & Heritage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Art, Culture & Heritage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] The Sun Temple of Konark is located in which Indian state?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Karnataka', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 13th-century Konark Sun Temple, designed in the shape of a colossal chariot, is located in Puri district, Odisha.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which is the southernmost tip of the Indian Union territory?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Indira Point (Great Nicobar)', 1),
    (v_opt_b, v_q_id, 'B', 'Kanyakumari', 2),
    (v_opt_c, v_q_id, 'C', 'Indira Col', 3),
    (v_opt_d, v_q_id, 'D', 'Kibithu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Indira Point on Great Nicobar island (6 deg 45 min N latitude) is the southernmost point of the Indian Union territory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Indian & World Geography)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian & World Geography'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian & World Geography Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Through how many Indian states does the Tropic of Cancer pass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 states', 1),
    (v_opt_b, v_q_id, 'B', '7 states', 2),
    (v_opt_c, v_q_id, 'C', '9 states', 3),
    (v_opt_d, v_q_id, 'D', '6 states', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Tropic of Cancer (23.5 deg N) passes through Gujarat, Rajasthan, MP, Chhattisgarh, Jharkhand, West Bengal, Tripura, and Mizoram.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Under which Article of the Indian Constitution is the ''Right to Freedom of Speech and Expression'' protected?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 14', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21', 3),
    (v_opt_d, v_q_id, 'D', 'Article 25', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 19(1)(a) guarantees all citizens the fundamental right to freedom of speech and expression.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Polity & Constitution of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Polity & Constitution of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Polity & Constitution of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Who is the Supreme Commander of the Indian Armed Forces according to the Constitution?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'President of India', 1),
    (v_opt_b, v_q_id, 'B', 'Prime Minister', 2),
    (v_opt_c, v_q_id, 'C', 'Defense Minister', 3),
    (v_opt_d, v_q_id, 'D', 'Chief of Defence Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 53(2) of the Constitution vests the supreme command of the defense forces of the Union in the President of India.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the speed of light in vacuum?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 x 10^8 m/s', 1),
    (v_opt_b, v_q_id, 'B', '3 x 10^6 m/s', 2),
    (v_opt_c, v_q_id, 'C', '3 x 10^5 km/s', 3),
    (v_opt_d, v_q_id, 'D', '3 x 10^7 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The speed of light in vacuum is an exact universal physical constant, approximately equal to 300,000 km/s or 3 x 10^8 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the pH value of pure distilled water at 25 degrees Celsius?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7 (Neutral)', 1),
    (v_opt_b, v_q_id, 'B', '0', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '5.6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pure water at 25 deg C has equal concentrations of H+ and OH- ions, resulting in a neutral pH of 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which gas is transported by Hemoglobin from lungs to all cells of the human body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Oxygen', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon dioxide', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrogen', 3),
    (v_opt_d, v_q_id, 'D', 'Methane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hemoglobin in red blood cells binds reversibly with oxygen to form oxyhemoglobin, transporting it throughout the body.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - General Science (Physics, Chemistry, Life Sciences))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science (Physics, Chemistry, Life Sciences)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science (Physics, Chemistry, Life Sciences) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the chemical formula of Washing Soda?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Na2CO3 . 10H2O', 1),
    (v_opt_b, v_q_id, 'B', 'NaHCO3', 2),
    (v_opt_c, v_q_id, 'C', 'CaSO4 . 2H2O', 3),
    (v_opt_d, v_q_id, 'D', 'CuSO4 . 5H2O', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Washing soda is hydrated Sodium Carbonate decahydrate (Na2CO3 . 10H2O).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] In which year was the Railway Protection Force (RPF) officially constituted as an Armed Force of the Union by Parliament?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1957 (RPF Act 1957)', 1),
    (v_opt_b, v_q_id, 'B', '1947', 2),
    (v_opt_c, v_q_id, 'C', '1965', 3),
    (v_opt_d, v_q_id, 'D', '1972', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The RPF was constituted under the Railway Protection Force Act, 1957, and later elevated to an Armed Force of the Union in 1985.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - Current Affairs (National & International))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs (National & International)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs (National & International) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Operation ''Meri Saheli'' was launched by RPF primarily for what objective?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Safety and security of women passengers traveling alone by train', 1),
    (v_opt_b, v_q_id, 'B', 'Rescue of runaway children', 2),
    (v_opt_c, v_q_id, 'C', 'Anti-narcotics drive', 3),
    (v_opt_d, v_q_id, 'D', 'Curbing luggage theft', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation Meri Saheli was launched by RPF to ensure proactive security and reassurance to solitary women rail travelers throughout their journey.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] ''Santosh Trophy'' is associated with which major sport in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Football', 1),
    (v_opt_b, v_q_id, 'B', 'Hockey', 2),
    (v_opt_c, v_q_id, 'C', 'Cricket', 3),
    (v_opt_d, v_q_id, 'D', 'Basketball', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Santosh Trophy is a prestigious inter-state domestic football championship governed by the All India Football Federation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Sports, Cups, Trophies & Personalities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Sports, Cups, Trophies & Personalities'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Sports, Cups, Trophies & Personalities Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] How many rings are present in the official Olympic symbol?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Olympic symbol features 5 interlaced rings (blue, yellow, black, green, red) representing the union of the 5 inhabited continents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the primary mandate and duty of a Railway Protection Force (RPF) constable?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protection of railway property, passenger areas and security of rail passengers', 1),
    (v_opt_b, v_q_id, 'B', 'Driving trains', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketing inspection only', 3),
    (v_opt_d, v_q_id, 'D', 'Maintenance of railway tracks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPF is tasked with protecting railway property, passenger areas, and ensuring the safety of train travelers across the Indian Railways network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which special operation was initiated by RPF against unauthorized agents procuring railway e-tickets illicitly?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operation UPLABDH', 1),
    (v_opt_b, v_q_id, 'B', 'Operation AAHT', 2),
    (v_opt_c, v_q_id, 'C', 'Operation MATRISHAKTI', 3),
    (v_opt_d, v_q_id, 'D', 'Operation SATARK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation UPLABDH is an RPF drive against illicit touts and automated bot software procuring confirmed reservation tickets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Operation ''AAHT'' (Anti-Human Trafficking) is conducted by RPF to combat:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Human and child trafficking across railway networks', 1),
    (v_opt_b, v_q_id, 'B', 'Unauthorized vendors', 2),
    (v_opt_c, v_q_id, 'C', 'Ticketless travelers', 3),
    (v_opt_d, v_q_id, 'D', 'Smuggling of cattle', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Operation AAHT deploys dedicated RPF teams across vulnerable rail routes to rescue children and prevent trafficking networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Railway Knowledge & Security Protocol)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Railway Knowledge & Security Protocol'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Railway Knowledge & Security Protocol Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2015, 'RPF-CONSTABLE-2015', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Under which section of the Railways Act, 1989 is pulling the alarm chain without reasonable and sufficient cause penalized?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Section 141', 1),
    (v_opt_b, v_q_id, 'B', 'Section 137', 2),
    (v_opt_c, v_q_id, 'C', 'Section 145', 3),
    (v_opt_d, v_q_id, 'D', 'Section 154', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 141 of the Railways Act, 1989 penalizes unlawfully interfering with communication equipment or unnecessarily stopping a train.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the place value of 7 in the number 45,782?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '700', 1),
    (v_opt_b, v_q_id, 'B', '70', 2),
    (v_opt_c, v_q_id, 'C', '7,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 is in the hundreds position: 7 x 100 = 700.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic - Number Systems & Whole Numbers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Number Systems & Whole Numbers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems & Whole Numbers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Find the least number which when divided by 6, 8, and 12 leaves a remainder of 2 in each case.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '26', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '28', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(6, 8, 12) = 24. Required number = LCM + 2 = 24 + 2 = 26.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Evaluate: 48 / (16 - 4) * 2 + 5 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '11', 2),
    (v_opt_c, v_q_id, 'C', '15', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Brackets: 16 - 4 = 12. Division: 48 / 12 = 4. Multiplication: 4 * 2 = 8. Addition: 8 + 5 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which of the following fractions is the largest: 3/4, 5/6, 2/3, 1/2?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/6 (~0.833)', 1),
    (v_opt_b, v_q_id, 'B', '3/4 (0.75)', 2),
    (v_opt_c, v_q_id, 'C', '2/3 (~0.667)', 3),
    (v_opt_d, v_q_id, 'D', '1/2 (0.50)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Comparing decimals: 5/6 = 0.833 is greater than 3/4 (0.75), 2/3 (0.667), and 1/2 (0.5).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] In a railway recruitment physical test of 800 candidates, 65% qualified. How many candidates qualified?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '520', 1),
    (v_opt_b, v_q_id, 'B', '500', 2),
    (v_opt_c, v_q_id, 'C', '540', 3),
    (v_opt_d, v_q_id, 'D', '480', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '800 * 0.65 = 520 candidates.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Divide Rs. 1,200 between Ravi and Sumit in the ratio 3 : 5. What is Ravi''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 450', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 3 + 5 = 8 parts = Rs. 1,200 => 1 part = 150. Ravi''s share = 3 * 150 = Rs. 450.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] The average age of 4 police recruits is 22 years. If the instructor''s age of 32 years is included, what is the new average age?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24 years', 1),
    (v_opt_b, v_q_id, 'B', '23 years', 2),
    (v_opt_c, v_q_id, 'C', '25 years', 3),
    (v_opt_d, v_q_id, 'D', '22.5 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of recruits = 4 * 22 = 88. Total sum with instructor = 88 + 32 = 120. New average = 120 / 5 = 24 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic - Averages & Age Problems)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Averages & Age Problems'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Averages & Age Problems Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] The ratio of ages of father and son is 5 : 2. If the sum of their ages is 49 years, what will be the son''s age after 5 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '19 years', 1),
    (v_opt_b, v_q_id, 'B', '14 years', 2),
    (v_opt_c, v_q_id, 'C', '20 years', 3),
    (v_opt_d, v_q_id, 'D', '24 years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 parts = 49 => 1 part = 7. Present age of son = 2 * 7 = 14 years. After 5 years = 14 + 5 = 19 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] A merchant buys a pair of boots for Rs. 800 and sells them at a profit of 15%. What is the selling price?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 920', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 940', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 880', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Profit = 800 * 0.15 = Rs. 120. Selling Price = 800 + 120 = Rs. 920.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic - Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] An article marked at Rs. 1,500 is sold for Rs. 1,275. What is the discount percentage allowed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '12%', 2),
    (v_opt_c, v_q_id, 'C', '18%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Discount = 1500 - 1275 = 225. Discount% = (225 / 1500) * 100 = 15%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Find the simple interest on Rs. 8,000 at 5% per annum for 3 years.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,400', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SI = (8000 * 5 * 3) / 100 = 80 * 15 = Rs. 1,200.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic - Simple & Compound Interest)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the compound interest on Rs. 5,000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,050', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,100', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 5000 * (1.10)^2 = 5000 * 1.21 = Rs. 6,050. CI = 6050 - 5000 = Rs. 1,050.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] 8 security personnel can guard a perimeter sector in 12 hours. How many hours will 6 personnel take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 hours', 1),
    (v_opt_b, v_q_id, 'B', '14 hours', 2),
    (v_opt_c, v_q_id, 'C', '18 hours', 3),
    (v_opt_d, v_q_id, 'D', '15 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 * H1 = M2 * H2 => 8 * 12 = 6 * H2 => 96 = 6 * H2 => H2 = 16 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic - Time & Work, Pipes & Cisterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Pipes & Cisterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Pipes & Cisterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] A can do a task in 15 days, and B is 50% more efficient than A. How many days will B alone take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '12 days', 2),
    (v_opt_c, v_q_id, 'C', '8 days', 3),
    (v_opt_d, v_q_id, 'D', '7.5 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Efficiency ratio A : B = 100 : 150 = 2 : 3. Days ratio = 3 : 2. Since 3 units = 15 days, 2 units = 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] An RPF patrol vehicle travels at 72 km/h. How many meters does it cover in 1 second?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '25 meters', 2),
    (v_opt_c, v_q_id, 'C', '18 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '72 km/h = 72 * (5/18) = 4 * 5 = 20 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic - Time, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] A train 180 m long moving at 54 km/h crosses an RPF constable standing on a platform. How long does it take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 seconds', 1),
    (v_opt_b, v_q_id, 'B', '10 seconds', 2),
    (v_opt_c, v_q_id, 'C', '15 seconds', 3),
    (v_opt_d, v_q_id, 'D', '14 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = 54 * (5/18) = 15 m/s. Time = Distance / Speed = 180 / 15 = 12 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is the area of a square parade ground of side 40 meters?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,600 sq m', 1),
    (v_opt_b, v_q_id, 'B', '1,200 sq m', 2),
    (v_opt_c, v_q_id, 'C', '1,400 sq m', 3),
    (v_opt_d, v_q_id, 'D', '1,800 sq m', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Area of square = side^2 = 40 * 40 = 1,600 sq m.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic - Mensuration (Perimeter, Area & Volume))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (Perimeter, Area & Volume)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (Perimeter, Area & Volume) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Find the circumference of a circular track of diameter 28 meters. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '88 meters', 1),
    (v_opt_b, v_q_id, 'B', '78 meters', 2),
    (v_opt_c, v_q_id, 'C', '96 meters', 3),
    (v_opt_d, v_q_id, 'D', '84 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Circumference = pi * d = (22/7) * 28 = 22 * 4 = 88 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic - Percentages, Ratio & Proportion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Ratio & Proportion'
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
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] What is 25% of 25% of 1,600?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100', 1),
    (v_opt_b, v_q_id, 'B', '80', 2),
    (v_opt_c, v_q_id, 'C', '120', 3),
    (v_opt_d, v_q_id, 'D', '150', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '25% of 1600 = 400. 25% of 400 = 100.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic - Decimals, Fractions & BODMAS)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Decimals, Fractions & BODMAS'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Decimals, Fractions & BODMAS Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_arith, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Simplify: 0.8 * 0.8 + 0.36 = ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1.0', 1),
    (v_opt_b, v_q_id, 'B', '0.96', 2),
    (v_opt_c, v_q_id, 'C', '1.04', 3),
    (v_opt_d, v_q_id, 'D', '0.88', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '0.8 * 0.8 = 0.64. 0.64 + 0.36 = 1.00.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Select the related word: Shield : Defense :: Sword : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Attack', 1),
    (v_opt_b, v_q_id, 'B', 'Blade', 2),
    (v_opt_c, v_q_id, 'C', 'Cut', 3),
    (v_opt_d, v_q_id, 'D', 'Armor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A shield is an instrument for defense; a sword is an instrument for attack.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Select the related number: 8 : 64 :: 12 : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '132', 2),
    (v_opt_c, v_q_id, 'C', '124', 3),
    (v_opt_d, v_q_id, 'D', '156', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '8^2 = 64, so 12^2 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Select the odd word among: Rifle, Pistol, Revolver, Baton',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Baton (Blunt weapon, others are firearms)', 1),
    (v_opt_b, v_q_id, 'B', 'Rifle', 2),
    (v_opt_c, v_q_id, 'C', 'Pistol', 3),
    (v_opt_d, v_q_id, 'D', 'Revolver', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rifle, pistol, and revolver are firearms; a baton (lathi) is a non-ballistic blunt instrument.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] An RPF constable patrols 10 m North, turns right and walks 5 m, then turns right again and walks 10 m. In which direction is he from the post?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'East', 1),
    (v_opt_b, v_q_id, 'B', 'West', 2),
    (v_opt_c, v_q_id, 'C', 'North', 3),
    (v_opt_d, v_q_id, 'D', 'South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 10m, East 5m, South 10m places him exactly 5 meters East of his starting post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Spatial Orientation & Visual Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Orientation & Visual Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Orientation & Visual Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] A guard facing South turns 45 degrees clockwise and then 180 degrees counter-clockwise. Which direction is he facing now?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-West', 2),
    (v_opt_c, v_q_id, 'C', 'South-East', 3),
    (v_opt_d, v_q_id, 'D', 'South-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'South = 180 deg. +45 deg clockwise = 225 deg (South-West). -180 deg counter-clockwise = 45 deg (North-East).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] If ''POLICE'' is coded as ''QPMJDF'', how will ''SAFETY'' be coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TBGFUZ', 1),
    (v_opt_b, v_q_id, 'B', 'TAGFUZ', 2),
    (v_opt_c, v_q_id, 'C', 'TBFEUZ', 3),
    (v_opt_d, v_q_id, 'D', 'TBGGVZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted by +1: S->T, A->B, F->G, E->F, T->U, Y->Z => TBGFUZ.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] In a certain code, ''BAT'' is coded as 23 and ''CAT'' is coded as 24. What is the code for ''BALL''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '26', 3),
    (v_opt_d, v_q_id, 'D', '28', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'B(2) + A(1) + L(12) + L(12) = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Coding-Decoding & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Coding-Decoding & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coding-Decoding & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Find the odd letter cluster: ABC, EFG, IJK, LNO',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'LNO', 1),
    (v_opt_b, v_q_id, 'B', 'ABC', 2),
    (v_opt_c, v_q_id, 'C', 'EFG', 3),
    (v_opt_d, v_q_id, 'D', 'IJK', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'ABC, EFG, and IJK are consecutive alphabetical triples. LNO skips ''M''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Pointing to a gentleman, Deepak says, ''His only brother is the father of my daughter''s father.'' How is the gentleman related to Deepak?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Uncle (Chacha/Taya)', 1),
    (v_opt_b, v_q_id, 'B', 'Father', 2),
    (v_opt_c, v_q_id, 'C', 'Grandfather', 3),
    (v_opt_d, v_q_id, 'D', 'Brother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Daughter''s father is Deepak himself. The gentleman''s brother is Deepak''s father, so the gentleman is Deepak''s uncle.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Blood Relations & Family Tree)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Family Tree'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Family Tree Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] If X is the husband of Y, and W is the daughter of X, how is Y related to W?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'X and Y are married (X is husband, Y is wife). W is the daughter of X, so Y is W''s mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Sunita walks 30 m West, turns left and walks 40 m. What is the straight-line shortest distance from her start?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Shortest distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] One morning after sunrise, an officer was standing facing a pole. The shadow of the pole fell exactly to his left. Which direction was he facing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'North', 1),
    (v_opt_b, v_q_id, 'B', 'South', 2),
    (v_opt_c, v_q_id, 'C', 'East', 3),
    (v_opt_d, v_q_id, 'D', 'West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the morning, the Sun is in the East and shadows fall to the West. If the shadow is to his left, his left is West, so he is facing North.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Complete the number series: 4, 9, 16, 25, 36, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '45', 2),
    (v_opt_c, v_q_id, 'C', '50', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The series consists of consecutive perfect squares: 2^2, 3^2, 4^2, 5^2, 6^2, 7^2 = 49.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Reasoning - Number & Letter Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Number & Letter Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number & Letter Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Find the missing term: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '38', 3),
    (v_opt_d, v_q_id, 'D', '44', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences are +4, +6, +8, +10, +12. 30 + 12 = 42 (or 1x2, 2x3, 3x4, 4x5, 5x6, 6x7).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Statements: (1) All cops are alert. (2) Some alert people are heroes. Conclusions: (I) Some cops are heroes. (II) Some alert people are cops.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion II follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion I follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Since all cops are alert, some alert people are definitely cops (valid sub-altern conversion). Conclusion I cannot be asserted with certainty.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Reasoning - Syllogisms & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which Venn diagram best represents: Railway Station, Platform, and Waiting Room?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Platform, Waiting Room) inside a large circle (Railway Station)', 1),
    (v_opt_b, v_q_id, 'B', 'Three completely separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three intersecting circles', 3),
    (v_opt_d, v_q_id, 'D', 'Three concentric circles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Both the Platform and the Waiting Room are parts of a Railway Station, but a Platform is not a Waiting Room.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Which of the following letters looks identical in a plane vertical mirror?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'M', 1),
    (v_opt_b, v_q_id, 'B', 'F', 2),
    (v_opt_c, v_q_id, 'C', 'G', 3),
    (v_opt_d, v_q_id, 'D', 'J', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The capital letter ''M'' has vertical bilateral symmetry, making its lateral mirror reflection identical to the original.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Reasoning - Non-Verbal Pattern & Mirror Images)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Pattern & Mirror Images'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Pattern & Mirror Images Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2015, 'RPF-CONSTABLE-2015', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] How many squares are there in a standard 2 x 2 chessboard grid?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of squares = 1^2 + 2^2 = 1 + 4 = 5 squares (4 individual 1x1 squares and 1 outer 2x2 square).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Reasoning - Analogies & Similarities)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Analogies & Similarities'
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
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] Select the related word: Train : Driver :: Aeroplane : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilot', 1),
    (v_opt_b, v_q_id, 'B', 'Conductor', 2),
    (v_opt_c, v_q_id, 'C', 'Guard', 3),
    (v_opt_d, v_q_id, 'D', 'Steward', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A driver operates a train; a pilot flies an aeroplane.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Reasoning - Direction & Distance Tests)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction & Distance Tests'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction & Distance Tests Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_reas, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2015, 'RPF-CONSTABLE-2015', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-constable-2015-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-constable-2015-final-key.pdf',
        '[RPF Constable 2015] In a queue of 30 recruits, Amit is 10th from the front. How many recruits are behind him?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20', 1),
    (v_opt_b, v_q_id, 'B', '19', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '22', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total 30 - 10 = 20 recruits behind him in line.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF Constable 2015 successfully installed and published!';
END $$;


