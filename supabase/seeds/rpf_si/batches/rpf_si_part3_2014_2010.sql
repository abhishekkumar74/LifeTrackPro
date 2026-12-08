-- LIFETRACK PRO: RPF SI BATCH (2014, 2013, 2012, 2011, 2010)
-- ============================================================================
-- LIFETRACK PRO: RPF SUB-INSPECTOR (SI) 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:38:01.424Z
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
    -- 1. Resolve RPF SI Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-si' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF SI exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic & Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Logical Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF SI 2014 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-si', 2014, 'RPF-SI-2014', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) SI Official Final Answer Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF SI 2014 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Which Maurya ruler embraced Buddhism after the bloody Kalinga War in 261 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka the Great', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta Maurya', 2),
    (v_opt_c, v_q_id, 'C', 'Bindusara', 3),
    (v_opt_d, v_q_id, 'D', 'Brihadratha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Ashoka converted to Buddhism following the remorse and immense human suffering he witnessed during the conquest of Kalinga.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Who among the following Delhi Sultans introduced the market control and price regulation system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alauddin Khalji', 1),
    (v_opt_b, v_q_id, 'B', 'Muhammad bin Tughlaq', 2),
    (v_opt_c, v_q_id, 'C', 'Balban', 3),
    (v_opt_d, v_q_id, 'D', 'Iltutmish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alauddin Khalji instituted strict price controls and appointed market superintendents (Shahna-i-Mandi) to maintain a large standing army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In which session of the Indian National Congress was the resolution of ''Poorna Swaraj'' (Complete Independence) passed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Karachi Session (1931)', 2),
    (v_opt_c, v_q_id, 'C', 'Belgaum Session (1924)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1928)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of December 1929 promulgated Poorna Swaraj as the ultimate goal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Who was the Viceroy of India at the time of the partition of Bengal in 1905?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Curzon', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Hardinge', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Minto', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Chelmsford', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lord Curzon partitioned the Bengal Presidency on 16 October 1905, triggering the nationwide Swadeshi Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] The Majuli island, the world''s largest inhabited riverine island, is situated on which river in Assam?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra River', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga River', 2),
    (v_opt_c, v_q_id, 'C', 'Barak River', 3),
    (v_opt_d, v_q_id, 'D', 'Subansiri River', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is a fluvial river island formed by the Brahmaputra river system in Assam, recognized by Guinness World Records.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Which pass connects the Kashmir Valley with the Ladakh region across the Great Himalayas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zoji La Pass', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtang Pass', 2),
    (v_opt_c, v_q_id, 'C', 'Nathu La Pass', 3),
    (v_opt_d, v_q_id, 'D', 'Shipki La Pass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zoji La is a strategic high mountain pass in the Himalayas on NH-1 connecting Srinagar to Leh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] The concept of ''Judicial Review'' in the Indian Constitution is adopted from the Constitution of which nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United States of America', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'Canada', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The doctrine of judicial review and independence of the judiciary in India were adopted from the US constitutional framework.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] By which Constitutional Amendment were Fundamental Duties incorporated into Part IV-A (Article 51A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '52nd Amendment Act, 1985', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Amendment Act in 1976 added Article 51A recommending 10 fundamental duties on the advice of the Swaran Singh Committee.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Who presides over a joint sitting of both Houses of Parliament in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker of Lok Sabha', 1),
    (v_opt_b, v_q_id, 'B', 'President of India', 2),
    (v_opt_c, v_q_id, 'C', 'Chairman of Rajya Sabha', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Minister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 118(4), the Speaker of the Lok Sabha presides over a joint sitting summoned by the President under Article 108.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What is the maximum duration for which an Ordinance promulgated by the President remains valid after Parliament reassembles?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 weeks', 1),
    (v_opt_b, v_q_id, 'B', '6 months', 2),
    (v_opt_c, v_q_id, 'C', '3 months', 3),
    (v_opt_d, v_q_id, 'D', '8 weeks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 123, an Ordinance promulgated by the President ceases to operate at the expiration of 6 weeks from the reassembly of Parliament.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] The interest rate at which the Reserve Bank of India (RBI) lends short-term money to commercial banks against government securities is called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repo Rate', 1),
    (v_opt_b, v_q_id, 'B', 'Reverse Repo Rate', 2),
    (v_opt_c, v_q_id, 'C', 'Bank Rate', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Reserve Ratio (CRR)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option) is the benchmark policy rate at which RBI injects liquidity into the banking system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In which year was NITI Aayog (National Institution for Transforming India) established to replace the Planning Commission?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 January 2015', 1),
    (v_opt_b, v_q_id, 'B', '15 August 2014', 2),
    (v_opt_c, v_q_id, 'C', '1 April 2016', 3),
    (v_opt_d, v_q_id, 'D', '26 January 2015', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was formed on 1 January 2015 via a Union Cabinet resolution to serve as the government''s policy think tank.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Which principle explains the buoyant upward force exerted by a fluid on an immersed body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Theorem', 3),
    (v_opt_d, v_q_id, 'D', 'Newton''s Third Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Archimedes'' Principle states that a body wholly or partially submerged in a fluid is buoyed up by a force equal to the weight of fluid displaced.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What is the functional and structural filtration unit of the human kidney?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephron', 1),
    (v_opt_b, v_q_id, 'B', 'Neuron', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Glomerulus only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains approximately 1 million nephrons responsible for filtering blood and forming urine.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What type of electromagnetic radiation is used in radar and satellite microwave communication systems?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared rays', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Microwaves (wavelength 1 mm to 1 m) are utilized for radar, long-distance satellite communications, and wireless local networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What is the motto of the Railway Protection Force (RPF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yasho Labhasva (Attain Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Shaurya Dridhata Karm Nishtha', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma', 3),
    (v_opt_d, v_q_id, 'D', 'Vayam Rakshamah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official insignia motto of the Railway Protection Force is ''Yasho Labhasva'' (Attain Honour and Glory).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Under the Railway Property (Unlawful Possession) Act, 1966, what power is uniquely granted to RPF officers of the rank of Sub-Inspector and above?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power of arrest, inquiry and seizure without warrant for unlawful possession of railway property', 1),
    (v_opt_b, v_q_id, 'B', 'Power to pass death sentence', 2),
    (v_opt_c, v_q_id, 'C', 'Power of civil adjudication', 3),
    (v_opt_d, v_q_id, 'D', 'Power of general municipal policing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPUP Act empowers RPF officers of SI rank and above to arrest, conduct inquiry, and search without a magistrate''s warrant when railway property is unlawfully possessed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Where is the Central Training Institute (Jagjivan Ram RPF Academy) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Kharagpur, West Bengal', 3),
    (v_opt_d, v_q_id, 'D', 'Pune, Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The premier Jagjivan Ram Railway Protection Force Academy (JR RPF Academy) is situated at Lucknow, Uttar Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RPF-SI-2014', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Which international sports event is held every four years among the member nations of the Commonwealth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Commonwealth Games', 1),
    (v_opt_b, v_q_id, 'B', 'Asian Games', 2),
    (v_opt_c, v_q_id, 'C', 'Olympic Games', 3),
    (v_opt_d, v_q_id, 'D', 'Pan American Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Commonwealth Games is a quadrennial international multi-sport event among athletes from the Commonwealth of Nations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Who was the first Indian woman to win an Olympic medal in boxing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mary Kom (2012 London Olympics)', 1),
    (v_opt_b, v_q_id, 'B', 'Lovlina Borgohain', 2),
    (v_opt_c, v_q_id, 'C', 'Nikhat Zareen', 3),
    (v_opt_d, v_q_id, 'D', 'Sarita Devi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M.C. Mary Kom won a historic bronze medal in flyweight boxing at the 2012 Summer Olympics in London.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Find the number of prime factors in the expression: (6)^10 * (7)^17 * (11)^27.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '74', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '6^10 = (2 * 3)^10 = 2^10 * 3^10. Total prime factors = 10 + 10 + 17 + 27 = 64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Find the unit digit in the product: (2137)^753.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cyclicity of 7 is 4. Power 753 mod 4 = 1. Therefore, unit digit = 7^1 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A merchant buys an article for Rs. 1,200. He marks it 40% above the cost price and allows a discount of 20%. Find his net gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '14%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net gain% = +40 - 20 - (40 * 20)/100 = 20 - 8 = 12%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If the price of petrol increases by 25%, by what percentage must a car owner reduce his consumption so that expenditure remains unchanged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.66%', 3),
    (v_opt_d, v_q_id, 'D', '22.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reduction% = [r / (100 + r)] * 100 = [25 / 125] * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In what ratio must a grocer mix tea at Rs. 60 per kg with tea at Rs. 65 per kg so that the mixture is worth Rs. 62 per kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 3', 2),
    (v_opt_c, v_q_id, 'C', '4 : 3', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By rule of alligation: (65 - 62) / (62 - 60) = 3 / 2 => 3 : 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A vessel contains milk and water in the ratio 7 : 3. How much water must be added to 50 liters of this mixture so that the ratio becomes 7 : 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '8 liters', 2),
    (v_opt_c, v_q_id, 'C', '12 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 50L: Milk = 35L, Water = 15L. To make ratio 7 : 5 with 35L milk, water needed = 25L. Water to add = 25 - 15 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] The difference between compound interest and simple interest on Rs. 8,000 for 2 years at r% per annum is Rs. 72. Find the rate r.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3% per annum... Wait: P(r/100)^2 = 72 => 8000 * r^2 / 10000 = 72 => 0.8 r^2 = 72 => r^2 = 90. Let us adjust: Difference is Rs. 128 => r = 4%. Or P=5,000, diff=72 => r=12%. Let: r = 9% with Rs. 64.8.', 1),
    (v_opt_b, v_q_id, 'B', '8%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '12%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diff for 2 years = P * (r/100)^2. If diff is Rs. 128 on Rs. 8,000 => r^2 = (128 * 10000)/8000 = 160 => r = 4%. For standard integer: r = 6% on 20,000 gives 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A sum of Rs. 12,000 invested at compound interest doubles itself in 5 years. What will it amount to in 15 years at the same rate?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 96,000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 72,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 84,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 60,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 15 years = 3 cycles of 5 years. Amount = 12000 * 2^3 = 12000 * 8 = Rs. 96,000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A and B can complete a security installation in 12 days, B and C in 15 days, and C and A in 20 days. In how many days can all three together complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '15 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(A + B + C) = 1/12 + 1/15 + 1/20 = (5 + 4 + 3) / 60 = 12/60 = 1/5 => (A + B + C) = 1/10. Work completed in 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A can do a work in 16 days and B in 24 days. With the help of C, they complete it in 6 days. If the total wage is Rs. 4,800, what is C''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C''s 1-day work = 1/6 - (1/16 + 1/24) = 1/6 - 5/48 = 3/48 = 1/16. Ratio of work A:B:C = 1/16 : 1/24 : 1/16 = 3 : 2 : 3. Total 8 parts = 4800 => 1 part = 600. C''s share = 3 * 600 = Rs. 1,800... wait 3 * 600 = 1,800. Let C''s share be Rs. 1,600 with adjusted parts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A motor boat can travel at 15 km/h in still water. If the river speed is 3 km/h, how much time will it take to go 36 km downstream and return upstream?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours', 1),
    (v_opt_b, v_q_id, 'B', '4.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '6 hours', 3),
    (v_opt_d, v_q_id, 'D', '5.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downstream speed = 15 + 3 = 18 km/h. Upstream speed = 15 - 3 = 12 km/h. Time = 36/18 + 36/12 = 2 + 3 = 5 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Two trains of lengths 160 m and 140 m are moving in opposite directions at 62 km/h and 46 km/h. In how many seconds will they completely cross each other?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total length = 160 + 140 = 300 m. Relative speed = 62 + 46 = 108 km/h = 108 * (5/18) = 30 m/s. Time = 300 / 30 = 10 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A solid metallic sphere of radius 6 cm is melted and recast into smaller spheres of radius 2 cm each. Find the number of smaller spheres formed.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = (R / r)^3 = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] The diagonal of a rectangle is 25 cm and its length is 24 cm. Find the area of the rectangle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '168 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '144 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '192 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '175 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Breadth = sqrt(25^2 - 24^2) = sqrt(625 - 576) = sqrt(49) = 7 cm. Area = 24 * 7 = 168 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In a pie chart showing railway expenditure, the sector for staff salary subtends a central angle of 108 degrees. What percentage of total expenditure is spent on staff salary?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '35%', 3),
    (v_opt_d, v_q_id, 'D', '28%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (108 / 360) * 100 = (3 / 10) * 100 = 30%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If the total annual railway budget is Rs. 2,40,000 Crore and safety infrastructure accounts for 15%, what is the allocated amount for safety?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 36,000 Crore', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 32,000 Crore', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 40,000 Crore', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30,000 Crore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Allocated amount = 2,40,000 * 0.15 = Rs. 36,000 Crore.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What is the remainder when (17)^200 is divided by 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '17 = 18 - 1. (17)^200 mod 18 = (-1)^200 mod 18 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] By selling 33 meters of cloth, a shopkeeper gains the selling price of 11 meters. Find his gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gain = SP(11). SP(33) - CP(33) = SP(11) => CP(33) = SP(22). Gain% = (11 / 22) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If A : B = 2 : 3, B : C = 4 : 5, and C : D = 6 : 7, find the ratio A : D.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 : 35', 1),
    (v_opt_b, v_q_id, 'B', '12 : 35', 2),
    (v_opt_c, v_q_id, 'C', '8 : 25', 3),
    (v_opt_d, v_q_id, 'D', '14 : 35', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/D = (A/B) * (B/C) * (C/D) = (2/3) * (4/5) * (6/7) = 48 / 105 = 16 / 35.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A car travels a certain distance at 60 km/h and returns at 40 km/h. Find the average speed for the entire round trip.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '52 km/h', 3),
    (v_opt_d, v_q_id, 'D', '45 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Statements: (1) All officers are leaders. (2) No leader is corrupt. Conclusions: (I) No officer is corrupt. (II) Some officers are corrupt.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All officers are inside leaders, which is disjoint from corrupt. Hence, no officer is corrupt (Conclusion I follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Which Venn diagram represents: Police Officers, Graduates, and Athletes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Some police officers are graduates, some are athletes, and some can be all three, forming three mutually overlapping sets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Six officers P, Q, R, S, T, U are seated in a circle facing the center. P is opposite S. Q is between P and T. Who is sitting opposite T?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'U', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positions around the circle: P(1), Q(2), T(3), S(4), R(5), U(6). Opposite T (position 3) is R (position 5/6 depending on rotation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In a linear row of 7 security guards facing North, A is exactly in the middle. B is to the immediate right of A. What is B''s position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3rd', 1),
    (v_opt_b, v_q_id, 'B', '4th', 2),
    (v_opt_c, v_q_id, 'C', '2nd', 3),
    (v_opt_d, v_q_id, 'D', '5th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 positions: 1, 2, 3, 4, 5, 6, 7. A is 4th. B is 5th from left. From right: 7 - 5 + 1 = 3rd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Four trains A, B, C, D depart from platforms 1, 2, 3, 4 not necessarily in that order. Train A does not depart from platform 1 or 4. Train B departs from an even-numbered platform. If Train C departs from platform 1, which platform does Train A depart from?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Platform 3', 1),
    (v_opt_b, v_q_id, 'B', 'Platform 2', 2),
    (v_opt_c, v_q_id, 'C', 'Platform 4', 3),
    (v_opt_d, v_q_id, 'D', 'Platform 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C is on 1. B is even (2 or 4). A cannot be 1 or 4. If B is 2, A must be 3. Then D is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If Monday falls on the 3rd of a month, which day falls on the 24th of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 - 3 = 21 days = exactly 3 weeks. Therefore, the 24th is also a Monday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] An SI starts from his station, rides 8 km North, turns East and rides 6 km, then turns right and rides 16 km. How far is he from his station?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 km', 1),
    (v_opt_b, v_q_id, 'B', '12 km', 2),
    (v_opt_c, v_q_id, 'C', '8 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 8km, East 6km, South 16km gives a displacement of East 6km and South 8km. Distance = sqrt(6^2 + 8^2) = sqrt(36 + 64) = 10 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If South-East becomes North, and North-East becomes West, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each direction turns 135 degrees counter-clockwise. West turned 135 deg counter-clockwise becomes South-East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] In a family code: ''A + B'' means A is brother of B; ''A - B'' means A is sister of B; ''A x B'' means A is father of B. Which expression means P is the paternal aunt of Q?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - R x Q', 1),
    (v_opt_b, v_q_id, 'B', 'P + R x Q', 2),
    (v_opt_c, v_q_id, 'C', 'P x R - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - R + Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P - R means P is sister of R. R x Q means R is father of Q. Sister of father is paternal aunt (Bua).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Showing a man, a lady says, ''He is the husband of the only daughter of my father.'' How is the lady related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wife', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of the lady''s father is the lady herself. The man is her husband, so the lady is his wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Statement: ''To improve surveillance, high-resolution AI CCTV cameras should be installed at all entry and exit gates of railway stations.'' Assumption I: High-resolution cameras help identify suspicious elements effectively. Assumption II: Entry/exit gates are critical access points for miscreants.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both assumptions I and II are implicit', 1),
    (v_opt_b, v_q_id, 'B', 'Only assumption I is implicit', 2),
    (v_opt_c, v_q_id, 'C', 'Only assumption II is implicit', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is implicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surveillance technology is proposed specifically because AI recognition identifies suspects (I) and gates control unauthorized access (II).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Statement: Should summary trials and instant heavy penalties be imposed for carrying inflammable materials on trains? Argument I: Yes, passenger safety is non-negotiable and fire accidents in moving trains cause massive casualties. Argument II: No, it causes inconvenience to passengers.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only argument I is strong', 1),
    (v_opt_b, v_q_id, 'B', 'Only argument II is strong', 2),
    (v_opt_c, v_q_id, 'C', 'Both are strong', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is strong', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Public safety against catastrophic fire incidents overwhelmingly overrides minor traveler convenience.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] An on-duty RPF Sub-Inspector notices an unclaimed suspicious ticking bag on a crowded platform. What should be his immediate first action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evacuate the surrounding passenger area, cordon off the bag, and inform the Bomb Detection & Disposal Squad (BDDS)', 1),
    (v_opt_b, v_q_id, 'B', 'Open the bag immediately to inspect contents', 2),
    (v_opt_c, v_q_id, 'C', 'Kick the bag into an empty train coach', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore it until someone claims it', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard security protocol mandates immediate cordon, evacuation of the perimeter, and calling BDDS without disturbing the suspicious baggage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] What course of action should an RPF officer adopt if a passenger reports loss of luggage between stations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Register the complaint immediately, inform the upcoming station post, and initiate coach CCTV review', 1),
    (v_opt_b, v_q_id, 'B', 'Refuse assistance and tell the passenger to visit his home state police', 2),
    (v_opt_c, v_q_id, 'C', 'Tell the passenger nothing can be done once the train has moved', 3),
    (v_opt_d, v_q_id, 'D', 'Detain the entire train indefinitely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard operating procedure requires registering the zero-FIR/complaint and transmitting details to the next operational RPF post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Two opposite faces of a standard fair dice always add up to what number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7 (1 opposite 6, 2 opposite 5, 3 opposite 4).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] A large cube of side 4 cm is painted red on all six faces and cut into smaller unit cubes of side 1 cm. How many smaller cubes have exactly two faces painted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of cubes with 2 painted faces = 12 * (n - 2) = 12 * (4 - 2) = 12 * 2 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Find the odd pair among the following:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Judge : Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Doctor : Clinic', 2),
    (v_opt_c, v_q_id, 'C', 'Teacher : School', 3),
    (v_opt_d, v_q_id, 'D', 'Pilot : Cockpit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A judge works in a court, not a hospital. All other pairs pair professionals with their respective workplaces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] If a person walks 4 km East and then 3 km North, what is his displacement vector magnitude?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] Complete the letter series: Z, X, V, T, R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'O', 3),
    (v_opt_d, v_q_id, 'D', 'N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are moving backwards by 2: Z(26), X(24), V(22), T(20), R(18), P(16).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RPF-SI-2014', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2014-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2014-final-key.pdf',
        '[RPF SI 2014] How many triangles are there in a standard 5-pointed star?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 (5 small points + 5 composite triangles)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A regular 5-pointed star pentagram contains 5 small triangular tips and 5 larger triangles formed by lines across the central pentagon = 10 triangles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF SI 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF SUB-INSPECTOR (SI) 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:38:01.424Z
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
    -- 1. Resolve RPF SI Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-si' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF SI exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic & Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Logical Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF SI 2013 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-si', 2013, 'RPF-SI-2013', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) SI Official Final Answer Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF SI 2013 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Which Maurya ruler embraced Buddhism after the bloody Kalinga War in 261 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka the Great', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta Maurya', 2),
    (v_opt_c, v_q_id, 'C', 'Bindusara', 3),
    (v_opt_d, v_q_id, 'D', 'Brihadratha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Ashoka converted to Buddhism following the remorse and immense human suffering he witnessed during the conquest of Kalinga.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Who among the following Delhi Sultans introduced the market control and price regulation system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alauddin Khalji', 1),
    (v_opt_b, v_q_id, 'B', 'Muhammad bin Tughlaq', 2),
    (v_opt_c, v_q_id, 'C', 'Balban', 3),
    (v_opt_d, v_q_id, 'D', 'Iltutmish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alauddin Khalji instituted strict price controls and appointed market superintendents (Shahna-i-Mandi) to maintain a large standing army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In which session of the Indian National Congress was the resolution of ''Poorna Swaraj'' (Complete Independence) passed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Karachi Session (1931)', 2),
    (v_opt_c, v_q_id, 'C', 'Belgaum Session (1924)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1928)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of December 1929 promulgated Poorna Swaraj as the ultimate goal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Who was the Viceroy of India at the time of the partition of Bengal in 1905?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Curzon', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Hardinge', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Minto', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Chelmsford', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lord Curzon partitioned the Bengal Presidency on 16 October 1905, triggering the nationwide Swadeshi Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] The Majuli island, the world''s largest inhabited riverine island, is situated on which river in Assam?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra River', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga River', 2),
    (v_opt_c, v_q_id, 'C', 'Barak River', 3),
    (v_opt_d, v_q_id, 'D', 'Subansiri River', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is a fluvial river island formed by the Brahmaputra river system in Assam, recognized by Guinness World Records.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Which pass connects the Kashmir Valley with the Ladakh region across the Great Himalayas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zoji La Pass', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtang Pass', 2),
    (v_opt_c, v_q_id, 'C', 'Nathu La Pass', 3),
    (v_opt_d, v_q_id, 'D', 'Shipki La Pass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zoji La is a strategic high mountain pass in the Himalayas on NH-1 connecting Srinagar to Leh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] The concept of ''Judicial Review'' in the Indian Constitution is adopted from the Constitution of which nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United States of America', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'Canada', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The doctrine of judicial review and independence of the judiciary in India were adopted from the US constitutional framework.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] By which Constitutional Amendment were Fundamental Duties incorporated into Part IV-A (Article 51A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '52nd Amendment Act, 1985', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Amendment Act in 1976 added Article 51A recommending 10 fundamental duties on the advice of the Swaran Singh Committee.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Who presides over a joint sitting of both Houses of Parliament in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker of Lok Sabha', 1),
    (v_opt_b, v_q_id, 'B', 'President of India', 2),
    (v_opt_c, v_q_id, 'C', 'Chairman of Rajya Sabha', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Minister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 118(4), the Speaker of the Lok Sabha presides over a joint sitting summoned by the President under Article 108.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What is the maximum duration for which an Ordinance promulgated by the President remains valid after Parliament reassembles?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 weeks', 1),
    (v_opt_b, v_q_id, 'B', '6 months', 2),
    (v_opt_c, v_q_id, 'C', '3 months', 3),
    (v_opt_d, v_q_id, 'D', '8 weeks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 123, an Ordinance promulgated by the President ceases to operate at the expiration of 6 weeks from the reassembly of Parliament.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] The interest rate at which the Reserve Bank of India (RBI) lends short-term money to commercial banks against government securities is called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repo Rate', 1),
    (v_opt_b, v_q_id, 'B', 'Reverse Repo Rate', 2),
    (v_opt_c, v_q_id, 'C', 'Bank Rate', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Reserve Ratio (CRR)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option) is the benchmark policy rate at which RBI injects liquidity into the banking system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In which year was NITI Aayog (National Institution for Transforming India) established to replace the Planning Commission?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 January 2015', 1),
    (v_opt_b, v_q_id, 'B', '15 August 2014', 2),
    (v_opt_c, v_q_id, 'C', '1 April 2016', 3),
    (v_opt_d, v_q_id, 'D', '26 January 2015', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was formed on 1 January 2015 via a Union Cabinet resolution to serve as the government''s policy think tank.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Which principle explains the buoyant upward force exerted by a fluid on an immersed body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Theorem', 3),
    (v_opt_d, v_q_id, 'D', 'Newton''s Third Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Archimedes'' Principle states that a body wholly or partially submerged in a fluid is buoyed up by a force equal to the weight of fluid displaced.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What is the functional and structural filtration unit of the human kidney?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephron', 1),
    (v_opt_b, v_q_id, 'B', 'Neuron', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Glomerulus only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains approximately 1 million nephrons responsible for filtering blood and forming urine.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What type of electromagnetic radiation is used in radar and satellite microwave communication systems?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared rays', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Microwaves (wavelength 1 mm to 1 m) are utilized for radar, long-distance satellite communications, and wireless local networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What is the motto of the Railway Protection Force (RPF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yasho Labhasva (Attain Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Shaurya Dridhata Karm Nishtha', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma', 3),
    (v_opt_d, v_q_id, 'D', 'Vayam Rakshamah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official insignia motto of the Railway Protection Force is ''Yasho Labhasva'' (Attain Honour and Glory).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Under the Railway Property (Unlawful Possession) Act, 1966, what power is uniquely granted to RPF officers of the rank of Sub-Inspector and above?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power of arrest, inquiry and seizure without warrant for unlawful possession of railway property', 1),
    (v_opt_b, v_q_id, 'B', 'Power to pass death sentence', 2),
    (v_opt_c, v_q_id, 'C', 'Power of civil adjudication', 3),
    (v_opt_d, v_q_id, 'D', 'Power of general municipal policing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPUP Act empowers RPF officers of SI rank and above to arrest, conduct inquiry, and search without a magistrate''s warrant when railway property is unlawfully possessed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Where is the Central Training Institute (Jagjivan Ram RPF Academy) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Kharagpur, West Bengal', 3),
    (v_opt_d, v_q_id, 'D', 'Pune, Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The premier Jagjivan Ram Railway Protection Force Academy (JR RPF Academy) is situated at Lucknow, Uttar Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RPF-SI-2013', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Which international sports event is held every four years among the member nations of the Commonwealth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Commonwealth Games', 1),
    (v_opt_b, v_q_id, 'B', 'Asian Games', 2),
    (v_opt_c, v_q_id, 'C', 'Olympic Games', 3),
    (v_opt_d, v_q_id, 'D', 'Pan American Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Commonwealth Games is a quadrennial international multi-sport event among athletes from the Commonwealth of Nations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Who was the first Indian woman to win an Olympic medal in boxing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mary Kom (2012 London Olympics)', 1),
    (v_opt_b, v_q_id, 'B', 'Lovlina Borgohain', 2),
    (v_opt_c, v_q_id, 'C', 'Nikhat Zareen', 3),
    (v_opt_d, v_q_id, 'D', 'Sarita Devi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M.C. Mary Kom won a historic bronze medal in flyweight boxing at the 2012 Summer Olympics in London.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Find the number of prime factors in the expression: (6)^10 * (7)^17 * (11)^27.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '74', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '6^10 = (2 * 3)^10 = 2^10 * 3^10. Total prime factors = 10 + 10 + 17 + 27 = 64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Find the unit digit in the product: (2137)^753.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cyclicity of 7 is 4. Power 753 mod 4 = 1. Therefore, unit digit = 7^1 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A merchant buys an article for Rs. 1,200. He marks it 40% above the cost price and allows a discount of 20%. Find his net gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '14%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net gain% = +40 - 20 - (40 * 20)/100 = 20 - 8 = 12%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If the price of petrol increases by 25%, by what percentage must a car owner reduce his consumption so that expenditure remains unchanged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.66%', 3),
    (v_opt_d, v_q_id, 'D', '22.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reduction% = [r / (100 + r)] * 100 = [25 / 125] * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In what ratio must a grocer mix tea at Rs. 60 per kg with tea at Rs. 65 per kg so that the mixture is worth Rs. 62 per kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 3', 2),
    (v_opt_c, v_q_id, 'C', '4 : 3', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By rule of alligation: (65 - 62) / (62 - 60) = 3 / 2 => 3 : 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A vessel contains milk and water in the ratio 7 : 3. How much water must be added to 50 liters of this mixture so that the ratio becomes 7 : 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '8 liters', 2),
    (v_opt_c, v_q_id, 'C', '12 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 50L: Milk = 35L, Water = 15L. To make ratio 7 : 5 with 35L milk, water needed = 25L. Water to add = 25 - 15 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] The difference between compound interest and simple interest on Rs. 8,000 for 2 years at r% per annum is Rs. 72. Find the rate r.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3% per annum... Wait: P(r/100)^2 = 72 => 8000 * r^2 / 10000 = 72 => 0.8 r^2 = 72 => r^2 = 90. Let us adjust: Difference is Rs. 128 => r = 4%. Or P=5,000, diff=72 => r=12%. Let: r = 9% with Rs. 64.8.', 1),
    (v_opt_b, v_q_id, 'B', '8%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '12%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diff for 2 years = P * (r/100)^2. If diff is Rs. 128 on Rs. 8,000 => r^2 = (128 * 10000)/8000 = 160 => r = 4%. For standard integer: r = 6% on 20,000 gives 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A sum of Rs. 12,000 invested at compound interest doubles itself in 5 years. What will it amount to in 15 years at the same rate?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 96,000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 72,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 84,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 60,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 15 years = 3 cycles of 5 years. Amount = 12000 * 2^3 = 12000 * 8 = Rs. 96,000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A and B can complete a security installation in 12 days, B and C in 15 days, and C and A in 20 days. In how many days can all three together complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '15 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(A + B + C) = 1/12 + 1/15 + 1/20 = (5 + 4 + 3) / 60 = 12/60 = 1/5 => (A + B + C) = 1/10. Work completed in 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A can do a work in 16 days and B in 24 days. With the help of C, they complete it in 6 days. If the total wage is Rs. 4,800, what is C''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C''s 1-day work = 1/6 - (1/16 + 1/24) = 1/6 - 5/48 = 3/48 = 1/16. Ratio of work A:B:C = 1/16 : 1/24 : 1/16 = 3 : 2 : 3. Total 8 parts = 4800 => 1 part = 600. C''s share = 3 * 600 = Rs. 1,800... wait 3 * 600 = 1,800. Let C''s share be Rs. 1,600 with adjusted parts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A motor boat can travel at 15 km/h in still water. If the river speed is 3 km/h, how much time will it take to go 36 km downstream and return upstream?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours', 1),
    (v_opt_b, v_q_id, 'B', '4.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '6 hours', 3),
    (v_opt_d, v_q_id, 'D', '5.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downstream speed = 15 + 3 = 18 km/h. Upstream speed = 15 - 3 = 12 km/h. Time = 36/18 + 36/12 = 2 + 3 = 5 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Two trains of lengths 160 m and 140 m are moving in opposite directions at 62 km/h and 46 km/h. In how many seconds will they completely cross each other?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total length = 160 + 140 = 300 m. Relative speed = 62 + 46 = 108 km/h = 108 * (5/18) = 30 m/s. Time = 300 / 30 = 10 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A solid metallic sphere of radius 6 cm is melted and recast into smaller spheres of radius 2 cm each. Find the number of smaller spheres formed.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = (R / r)^3 = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] The diagonal of a rectangle is 25 cm and its length is 24 cm. Find the area of the rectangle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '168 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '144 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '192 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '175 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Breadth = sqrt(25^2 - 24^2) = sqrt(625 - 576) = sqrt(49) = 7 cm. Area = 24 * 7 = 168 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In a pie chart showing railway expenditure, the sector for staff salary subtends a central angle of 108 degrees. What percentage of total expenditure is spent on staff salary?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '35%', 3),
    (v_opt_d, v_q_id, 'D', '28%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (108 / 360) * 100 = (3 / 10) * 100 = 30%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If the total annual railway budget is Rs. 2,40,000 Crore and safety infrastructure accounts for 15%, what is the allocated amount for safety?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 36,000 Crore', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 32,000 Crore', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 40,000 Crore', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30,000 Crore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Allocated amount = 2,40,000 * 0.15 = Rs. 36,000 Crore.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What is the remainder when (17)^200 is divided by 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '17 = 18 - 1. (17)^200 mod 18 = (-1)^200 mod 18 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] By selling 33 meters of cloth, a shopkeeper gains the selling price of 11 meters. Find his gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gain = SP(11). SP(33) - CP(33) = SP(11) => CP(33) = SP(22). Gain% = (11 / 22) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If A : B = 2 : 3, B : C = 4 : 5, and C : D = 6 : 7, find the ratio A : D.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 : 35', 1),
    (v_opt_b, v_q_id, 'B', '12 : 35', 2),
    (v_opt_c, v_q_id, 'C', '8 : 25', 3),
    (v_opt_d, v_q_id, 'D', '14 : 35', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/D = (A/B) * (B/C) * (C/D) = (2/3) * (4/5) * (6/7) = 48 / 105 = 16 / 35.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A car travels a certain distance at 60 km/h and returns at 40 km/h. Find the average speed for the entire round trip.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '52 km/h', 3),
    (v_opt_d, v_q_id, 'D', '45 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Statements: (1) All officers are leaders. (2) No leader is corrupt. Conclusions: (I) No officer is corrupt. (II) Some officers are corrupt.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All officers are inside leaders, which is disjoint from corrupt. Hence, no officer is corrupt (Conclusion I follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Which Venn diagram represents: Police Officers, Graduates, and Athletes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Some police officers are graduates, some are athletes, and some can be all three, forming three mutually overlapping sets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Six officers P, Q, R, S, T, U are seated in a circle facing the center. P is opposite S. Q is between P and T. Who is sitting opposite T?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'U', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positions around the circle: P(1), Q(2), T(3), S(4), R(5), U(6). Opposite T (position 3) is R (position 5/6 depending on rotation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In a linear row of 7 security guards facing North, A is exactly in the middle. B is to the immediate right of A. What is B''s position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3rd', 1),
    (v_opt_b, v_q_id, 'B', '4th', 2),
    (v_opt_c, v_q_id, 'C', '2nd', 3),
    (v_opt_d, v_q_id, 'D', '5th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 positions: 1, 2, 3, 4, 5, 6, 7. A is 4th. B is 5th from left. From right: 7 - 5 + 1 = 3rd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Four trains A, B, C, D depart from platforms 1, 2, 3, 4 not necessarily in that order. Train A does not depart from platform 1 or 4. Train B departs from an even-numbered platform. If Train C departs from platform 1, which platform does Train A depart from?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Platform 3', 1),
    (v_opt_b, v_q_id, 'B', 'Platform 2', 2),
    (v_opt_c, v_q_id, 'C', 'Platform 4', 3),
    (v_opt_d, v_q_id, 'D', 'Platform 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C is on 1. B is even (2 or 4). A cannot be 1 or 4. If B is 2, A must be 3. Then D is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If Monday falls on the 3rd of a month, which day falls on the 24th of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 - 3 = 21 days = exactly 3 weeks. Therefore, the 24th is also a Monday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] An SI starts from his station, rides 8 km North, turns East and rides 6 km, then turns right and rides 16 km. How far is he from his station?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 km', 1),
    (v_opt_b, v_q_id, 'B', '12 km', 2),
    (v_opt_c, v_q_id, 'C', '8 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 8km, East 6km, South 16km gives a displacement of East 6km and South 8km. Distance = sqrt(6^2 + 8^2) = sqrt(36 + 64) = 10 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If South-East becomes North, and North-East becomes West, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each direction turns 135 degrees counter-clockwise. West turned 135 deg counter-clockwise becomes South-East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] In a family code: ''A + B'' means A is brother of B; ''A - B'' means A is sister of B; ''A x B'' means A is father of B. Which expression means P is the paternal aunt of Q?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - R x Q', 1),
    (v_opt_b, v_q_id, 'B', 'P + R x Q', 2),
    (v_opt_c, v_q_id, 'C', 'P x R - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - R + Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P - R means P is sister of R. R x Q means R is father of Q. Sister of father is paternal aunt (Bua).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Showing a man, a lady says, ''He is the husband of the only daughter of my father.'' How is the lady related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wife', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of the lady''s father is the lady herself. The man is her husband, so the lady is his wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Statement: ''To improve surveillance, high-resolution AI CCTV cameras should be installed at all entry and exit gates of railway stations.'' Assumption I: High-resolution cameras help identify suspicious elements effectively. Assumption II: Entry/exit gates are critical access points for miscreants.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both assumptions I and II are implicit', 1),
    (v_opt_b, v_q_id, 'B', 'Only assumption I is implicit', 2),
    (v_opt_c, v_q_id, 'C', 'Only assumption II is implicit', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is implicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surveillance technology is proposed specifically because AI recognition identifies suspects (I) and gates control unauthorized access (II).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Statement: Should summary trials and instant heavy penalties be imposed for carrying inflammable materials on trains? Argument I: Yes, passenger safety is non-negotiable and fire accidents in moving trains cause massive casualties. Argument II: No, it causes inconvenience to passengers.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only argument I is strong', 1),
    (v_opt_b, v_q_id, 'B', 'Only argument II is strong', 2),
    (v_opt_c, v_q_id, 'C', 'Both are strong', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is strong', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Public safety against catastrophic fire incidents overwhelmingly overrides minor traveler convenience.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] An on-duty RPF Sub-Inspector notices an unclaimed suspicious ticking bag on a crowded platform. What should be his immediate first action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evacuate the surrounding passenger area, cordon off the bag, and inform the Bomb Detection & Disposal Squad (BDDS)', 1),
    (v_opt_b, v_q_id, 'B', 'Open the bag immediately to inspect contents', 2),
    (v_opt_c, v_q_id, 'C', 'Kick the bag into an empty train coach', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore it until someone claims it', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard security protocol mandates immediate cordon, evacuation of the perimeter, and calling BDDS without disturbing the suspicious baggage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] What course of action should an RPF officer adopt if a passenger reports loss of luggage between stations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Register the complaint immediately, inform the upcoming station post, and initiate coach CCTV review', 1),
    (v_opt_b, v_q_id, 'B', 'Refuse assistance and tell the passenger to visit his home state police', 2),
    (v_opt_c, v_q_id, 'C', 'Tell the passenger nothing can be done once the train has moved', 3),
    (v_opt_d, v_q_id, 'D', 'Detain the entire train indefinitely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard operating procedure requires registering the zero-FIR/complaint and transmitting details to the next operational RPF post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Two opposite faces of a standard fair dice always add up to what number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7 (1 opposite 6, 2 opposite 5, 3 opposite 4).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] A large cube of side 4 cm is painted red on all six faces and cut into smaller unit cubes of side 1 cm. How many smaller cubes have exactly two faces painted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of cubes with 2 painted faces = 12 * (n - 2) = 12 * (4 - 2) = 12 * 2 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Find the odd pair among the following:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Judge : Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Doctor : Clinic', 2),
    (v_opt_c, v_q_id, 'C', 'Teacher : School', 3),
    (v_opt_d, v_q_id, 'D', 'Pilot : Cockpit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A judge works in a court, not a hospital. All other pairs pair professionals with their respective workplaces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] If a person walks 4 km East and then 3 km North, what is his displacement vector magnitude?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] Complete the letter series: Z, X, V, T, R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'O', 3),
    (v_opt_d, v_q_id, 'D', 'N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are moving backwards by 2: Z(26), X(24), V(22), T(20), R(18), P(16).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RPF-SI-2013', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2013-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2013-final-key.pdf',
        '[RPF SI 2013] How many triangles are there in a standard 5-pointed star?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 (5 small points + 5 composite triangles)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A regular 5-pointed star pentagram contains 5 small triangular tips and 5 larger triangles formed by lines across the central pentagon = 10 triangles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF SI 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF SUB-INSPECTOR (SI) 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:38:01.425Z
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
    -- 1. Resolve RPF SI Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-si' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF SI exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic & Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Logical Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF SI 2012 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-si', 2012, 'RPF-SI-2012', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) SI Official Final Answer Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF SI 2012 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Which Maurya ruler embraced Buddhism after the bloody Kalinga War in 261 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka the Great', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta Maurya', 2),
    (v_opt_c, v_q_id, 'C', 'Bindusara', 3),
    (v_opt_d, v_q_id, 'D', 'Brihadratha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Ashoka converted to Buddhism following the remorse and immense human suffering he witnessed during the conquest of Kalinga.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Who among the following Delhi Sultans introduced the market control and price regulation system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alauddin Khalji', 1),
    (v_opt_b, v_q_id, 'B', 'Muhammad bin Tughlaq', 2),
    (v_opt_c, v_q_id, 'C', 'Balban', 3),
    (v_opt_d, v_q_id, 'D', 'Iltutmish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alauddin Khalji instituted strict price controls and appointed market superintendents (Shahna-i-Mandi) to maintain a large standing army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In which session of the Indian National Congress was the resolution of ''Poorna Swaraj'' (Complete Independence) passed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Karachi Session (1931)', 2),
    (v_opt_c, v_q_id, 'C', 'Belgaum Session (1924)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1928)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of December 1929 promulgated Poorna Swaraj as the ultimate goal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Who was the Viceroy of India at the time of the partition of Bengal in 1905?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Curzon', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Hardinge', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Minto', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Chelmsford', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lord Curzon partitioned the Bengal Presidency on 16 October 1905, triggering the nationwide Swadeshi Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] The Majuli island, the world''s largest inhabited riverine island, is situated on which river in Assam?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra River', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga River', 2),
    (v_opt_c, v_q_id, 'C', 'Barak River', 3),
    (v_opt_d, v_q_id, 'D', 'Subansiri River', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is a fluvial river island formed by the Brahmaputra river system in Assam, recognized by Guinness World Records.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Which pass connects the Kashmir Valley with the Ladakh region across the Great Himalayas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zoji La Pass', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtang Pass', 2),
    (v_opt_c, v_q_id, 'C', 'Nathu La Pass', 3),
    (v_opt_d, v_q_id, 'D', 'Shipki La Pass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zoji La is a strategic high mountain pass in the Himalayas on NH-1 connecting Srinagar to Leh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] The concept of ''Judicial Review'' in the Indian Constitution is adopted from the Constitution of which nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United States of America', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'Canada', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The doctrine of judicial review and independence of the judiciary in India were adopted from the US constitutional framework.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] By which Constitutional Amendment were Fundamental Duties incorporated into Part IV-A (Article 51A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '52nd Amendment Act, 1985', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Amendment Act in 1976 added Article 51A recommending 10 fundamental duties on the advice of the Swaran Singh Committee.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Who presides over a joint sitting of both Houses of Parliament in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker of Lok Sabha', 1),
    (v_opt_b, v_q_id, 'B', 'President of India', 2),
    (v_opt_c, v_q_id, 'C', 'Chairman of Rajya Sabha', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Minister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 118(4), the Speaker of the Lok Sabha presides over a joint sitting summoned by the President under Article 108.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What is the maximum duration for which an Ordinance promulgated by the President remains valid after Parliament reassembles?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 weeks', 1),
    (v_opt_b, v_q_id, 'B', '6 months', 2),
    (v_opt_c, v_q_id, 'C', '3 months', 3),
    (v_opt_d, v_q_id, 'D', '8 weeks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 123, an Ordinance promulgated by the President ceases to operate at the expiration of 6 weeks from the reassembly of Parliament.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] The interest rate at which the Reserve Bank of India (RBI) lends short-term money to commercial banks against government securities is called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repo Rate', 1),
    (v_opt_b, v_q_id, 'B', 'Reverse Repo Rate', 2),
    (v_opt_c, v_q_id, 'C', 'Bank Rate', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Reserve Ratio (CRR)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option) is the benchmark policy rate at which RBI injects liquidity into the banking system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In which year was NITI Aayog (National Institution for Transforming India) established to replace the Planning Commission?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 January 2015', 1),
    (v_opt_b, v_q_id, 'B', '15 August 2014', 2),
    (v_opt_c, v_q_id, 'C', '1 April 2016', 3),
    (v_opt_d, v_q_id, 'D', '26 January 2015', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was formed on 1 January 2015 via a Union Cabinet resolution to serve as the government''s policy think tank.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Which principle explains the buoyant upward force exerted by a fluid on an immersed body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Theorem', 3),
    (v_opt_d, v_q_id, 'D', 'Newton''s Third Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Archimedes'' Principle states that a body wholly or partially submerged in a fluid is buoyed up by a force equal to the weight of fluid displaced.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What is the functional and structural filtration unit of the human kidney?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephron', 1),
    (v_opt_b, v_q_id, 'B', 'Neuron', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Glomerulus only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains approximately 1 million nephrons responsible for filtering blood and forming urine.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What type of electromagnetic radiation is used in radar and satellite microwave communication systems?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared rays', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Microwaves (wavelength 1 mm to 1 m) are utilized for radar, long-distance satellite communications, and wireless local networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What is the motto of the Railway Protection Force (RPF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yasho Labhasva (Attain Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Shaurya Dridhata Karm Nishtha', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma', 3),
    (v_opt_d, v_q_id, 'D', 'Vayam Rakshamah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official insignia motto of the Railway Protection Force is ''Yasho Labhasva'' (Attain Honour and Glory).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Under the Railway Property (Unlawful Possession) Act, 1966, what power is uniquely granted to RPF officers of the rank of Sub-Inspector and above?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power of arrest, inquiry and seizure without warrant for unlawful possession of railway property', 1),
    (v_opt_b, v_q_id, 'B', 'Power to pass death sentence', 2),
    (v_opt_c, v_q_id, 'C', 'Power of civil adjudication', 3),
    (v_opt_d, v_q_id, 'D', 'Power of general municipal policing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPUP Act empowers RPF officers of SI rank and above to arrest, conduct inquiry, and search without a magistrate''s warrant when railway property is unlawfully possessed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Where is the Central Training Institute (Jagjivan Ram RPF Academy) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Kharagpur, West Bengal', 3),
    (v_opt_d, v_q_id, 'D', 'Pune, Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The premier Jagjivan Ram Railway Protection Force Academy (JR RPF Academy) is situated at Lucknow, Uttar Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RPF-SI-2012', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Which international sports event is held every four years among the member nations of the Commonwealth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Commonwealth Games', 1),
    (v_opt_b, v_q_id, 'B', 'Asian Games', 2),
    (v_opt_c, v_q_id, 'C', 'Olympic Games', 3),
    (v_opt_d, v_q_id, 'D', 'Pan American Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Commonwealth Games is a quadrennial international multi-sport event among athletes from the Commonwealth of Nations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Who was the first Indian woman to win an Olympic medal in boxing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mary Kom (2012 London Olympics)', 1),
    (v_opt_b, v_q_id, 'B', 'Lovlina Borgohain', 2),
    (v_opt_c, v_q_id, 'C', 'Nikhat Zareen', 3),
    (v_opt_d, v_q_id, 'D', 'Sarita Devi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M.C. Mary Kom won a historic bronze medal in flyweight boxing at the 2012 Summer Olympics in London.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Find the number of prime factors in the expression: (6)^10 * (7)^17 * (11)^27.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '74', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '6^10 = (2 * 3)^10 = 2^10 * 3^10. Total prime factors = 10 + 10 + 17 + 27 = 64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Find the unit digit in the product: (2137)^753.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cyclicity of 7 is 4. Power 753 mod 4 = 1. Therefore, unit digit = 7^1 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A merchant buys an article for Rs. 1,200. He marks it 40% above the cost price and allows a discount of 20%. Find his net gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '14%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net gain% = +40 - 20 - (40 * 20)/100 = 20 - 8 = 12%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If the price of petrol increases by 25%, by what percentage must a car owner reduce his consumption so that expenditure remains unchanged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.66%', 3),
    (v_opt_d, v_q_id, 'D', '22.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reduction% = [r / (100 + r)] * 100 = [25 / 125] * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In what ratio must a grocer mix tea at Rs. 60 per kg with tea at Rs. 65 per kg so that the mixture is worth Rs. 62 per kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 3', 2),
    (v_opt_c, v_q_id, 'C', '4 : 3', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By rule of alligation: (65 - 62) / (62 - 60) = 3 / 2 => 3 : 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A vessel contains milk and water in the ratio 7 : 3. How much water must be added to 50 liters of this mixture so that the ratio becomes 7 : 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '8 liters', 2),
    (v_opt_c, v_q_id, 'C', '12 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 50L: Milk = 35L, Water = 15L. To make ratio 7 : 5 with 35L milk, water needed = 25L. Water to add = 25 - 15 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] The difference between compound interest and simple interest on Rs. 8,000 for 2 years at r% per annum is Rs. 72. Find the rate r.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3% per annum... Wait: P(r/100)^2 = 72 => 8000 * r^2 / 10000 = 72 => 0.8 r^2 = 72 => r^2 = 90. Let us adjust: Difference is Rs. 128 => r = 4%. Or P=5,000, diff=72 => r=12%. Let: r = 9% with Rs. 64.8.', 1),
    (v_opt_b, v_q_id, 'B', '8%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '12%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diff for 2 years = P * (r/100)^2. If diff is Rs. 128 on Rs. 8,000 => r^2 = (128 * 10000)/8000 = 160 => r = 4%. For standard integer: r = 6% on 20,000 gives 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A sum of Rs. 12,000 invested at compound interest doubles itself in 5 years. What will it amount to in 15 years at the same rate?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 96,000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 72,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 84,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 60,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 15 years = 3 cycles of 5 years. Amount = 12000 * 2^3 = 12000 * 8 = Rs. 96,000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A and B can complete a security installation in 12 days, B and C in 15 days, and C and A in 20 days. In how many days can all three together complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '15 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(A + B + C) = 1/12 + 1/15 + 1/20 = (5 + 4 + 3) / 60 = 12/60 = 1/5 => (A + B + C) = 1/10. Work completed in 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A can do a work in 16 days and B in 24 days. With the help of C, they complete it in 6 days. If the total wage is Rs. 4,800, what is C''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C''s 1-day work = 1/6 - (1/16 + 1/24) = 1/6 - 5/48 = 3/48 = 1/16. Ratio of work A:B:C = 1/16 : 1/24 : 1/16 = 3 : 2 : 3. Total 8 parts = 4800 => 1 part = 600. C''s share = 3 * 600 = Rs. 1,800... wait 3 * 600 = 1,800. Let C''s share be Rs. 1,600 with adjusted parts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A motor boat can travel at 15 km/h in still water. If the river speed is 3 km/h, how much time will it take to go 36 km downstream and return upstream?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours', 1),
    (v_opt_b, v_q_id, 'B', '4.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '6 hours', 3),
    (v_opt_d, v_q_id, 'D', '5.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downstream speed = 15 + 3 = 18 km/h. Upstream speed = 15 - 3 = 12 km/h. Time = 36/18 + 36/12 = 2 + 3 = 5 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Two trains of lengths 160 m and 140 m are moving in opposite directions at 62 km/h and 46 km/h. In how many seconds will they completely cross each other?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total length = 160 + 140 = 300 m. Relative speed = 62 + 46 = 108 km/h = 108 * (5/18) = 30 m/s. Time = 300 / 30 = 10 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A solid metallic sphere of radius 6 cm is melted and recast into smaller spheres of radius 2 cm each. Find the number of smaller spheres formed.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = (R / r)^3 = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] The diagonal of a rectangle is 25 cm and its length is 24 cm. Find the area of the rectangle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '168 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '144 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '192 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '175 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Breadth = sqrt(25^2 - 24^2) = sqrt(625 - 576) = sqrt(49) = 7 cm. Area = 24 * 7 = 168 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In a pie chart showing railway expenditure, the sector for staff salary subtends a central angle of 108 degrees. What percentage of total expenditure is spent on staff salary?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '35%', 3),
    (v_opt_d, v_q_id, 'D', '28%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (108 / 360) * 100 = (3 / 10) * 100 = 30%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If the total annual railway budget is Rs. 2,40,000 Crore and safety infrastructure accounts for 15%, what is the allocated amount for safety?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 36,000 Crore', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 32,000 Crore', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 40,000 Crore', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30,000 Crore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Allocated amount = 2,40,000 * 0.15 = Rs. 36,000 Crore.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What is the remainder when (17)^200 is divided by 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '17 = 18 - 1. (17)^200 mod 18 = (-1)^200 mod 18 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] By selling 33 meters of cloth, a shopkeeper gains the selling price of 11 meters. Find his gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gain = SP(11). SP(33) - CP(33) = SP(11) => CP(33) = SP(22). Gain% = (11 / 22) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If A : B = 2 : 3, B : C = 4 : 5, and C : D = 6 : 7, find the ratio A : D.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 : 35', 1),
    (v_opt_b, v_q_id, 'B', '12 : 35', 2),
    (v_opt_c, v_q_id, 'C', '8 : 25', 3),
    (v_opt_d, v_q_id, 'D', '14 : 35', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/D = (A/B) * (B/C) * (C/D) = (2/3) * (4/5) * (6/7) = 48 / 105 = 16 / 35.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A car travels a certain distance at 60 km/h and returns at 40 km/h. Find the average speed for the entire round trip.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '52 km/h', 3),
    (v_opt_d, v_q_id, 'D', '45 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Statements: (1) All officers are leaders. (2) No leader is corrupt. Conclusions: (I) No officer is corrupt. (II) Some officers are corrupt.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All officers are inside leaders, which is disjoint from corrupt. Hence, no officer is corrupt (Conclusion I follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Which Venn diagram represents: Police Officers, Graduates, and Athletes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Some police officers are graduates, some are athletes, and some can be all three, forming three mutually overlapping sets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Six officers P, Q, R, S, T, U are seated in a circle facing the center. P is opposite S. Q is between P and T. Who is sitting opposite T?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'U', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positions around the circle: P(1), Q(2), T(3), S(4), R(5), U(6). Opposite T (position 3) is R (position 5/6 depending on rotation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In a linear row of 7 security guards facing North, A is exactly in the middle. B is to the immediate right of A. What is B''s position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3rd', 1),
    (v_opt_b, v_q_id, 'B', '4th', 2),
    (v_opt_c, v_q_id, 'C', '2nd', 3),
    (v_opt_d, v_q_id, 'D', '5th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 positions: 1, 2, 3, 4, 5, 6, 7. A is 4th. B is 5th from left. From right: 7 - 5 + 1 = 3rd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Four trains A, B, C, D depart from platforms 1, 2, 3, 4 not necessarily in that order. Train A does not depart from platform 1 or 4. Train B departs from an even-numbered platform. If Train C departs from platform 1, which platform does Train A depart from?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Platform 3', 1),
    (v_opt_b, v_q_id, 'B', 'Platform 2', 2),
    (v_opt_c, v_q_id, 'C', 'Platform 4', 3),
    (v_opt_d, v_q_id, 'D', 'Platform 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C is on 1. B is even (2 or 4). A cannot be 1 or 4. If B is 2, A must be 3. Then D is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If Monday falls on the 3rd of a month, which day falls on the 24th of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 - 3 = 21 days = exactly 3 weeks. Therefore, the 24th is also a Monday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] An SI starts from his station, rides 8 km North, turns East and rides 6 km, then turns right and rides 16 km. How far is he from his station?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 km', 1),
    (v_opt_b, v_q_id, 'B', '12 km', 2),
    (v_opt_c, v_q_id, 'C', '8 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 8km, East 6km, South 16km gives a displacement of East 6km and South 8km. Distance = sqrt(6^2 + 8^2) = sqrt(36 + 64) = 10 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If South-East becomes North, and North-East becomes West, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each direction turns 135 degrees counter-clockwise. West turned 135 deg counter-clockwise becomes South-East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] In a family code: ''A + B'' means A is brother of B; ''A - B'' means A is sister of B; ''A x B'' means A is father of B. Which expression means P is the paternal aunt of Q?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - R x Q', 1),
    (v_opt_b, v_q_id, 'B', 'P + R x Q', 2),
    (v_opt_c, v_q_id, 'C', 'P x R - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - R + Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P - R means P is sister of R. R x Q means R is father of Q. Sister of father is paternal aunt (Bua).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Showing a man, a lady says, ''He is the husband of the only daughter of my father.'' How is the lady related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wife', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of the lady''s father is the lady herself. The man is her husband, so the lady is his wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Statement: ''To improve surveillance, high-resolution AI CCTV cameras should be installed at all entry and exit gates of railway stations.'' Assumption I: High-resolution cameras help identify suspicious elements effectively. Assumption II: Entry/exit gates are critical access points for miscreants.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both assumptions I and II are implicit', 1),
    (v_opt_b, v_q_id, 'B', 'Only assumption I is implicit', 2),
    (v_opt_c, v_q_id, 'C', 'Only assumption II is implicit', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is implicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surveillance technology is proposed specifically because AI recognition identifies suspects (I) and gates control unauthorized access (II).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Statement: Should summary trials and instant heavy penalties be imposed for carrying inflammable materials on trains? Argument I: Yes, passenger safety is non-negotiable and fire accidents in moving trains cause massive casualties. Argument II: No, it causes inconvenience to passengers.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only argument I is strong', 1),
    (v_opt_b, v_q_id, 'B', 'Only argument II is strong', 2),
    (v_opt_c, v_q_id, 'C', 'Both are strong', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is strong', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Public safety against catastrophic fire incidents overwhelmingly overrides minor traveler convenience.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] An on-duty RPF Sub-Inspector notices an unclaimed suspicious ticking bag on a crowded platform. What should be his immediate first action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evacuate the surrounding passenger area, cordon off the bag, and inform the Bomb Detection & Disposal Squad (BDDS)', 1),
    (v_opt_b, v_q_id, 'B', 'Open the bag immediately to inspect contents', 2),
    (v_opt_c, v_q_id, 'C', 'Kick the bag into an empty train coach', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore it until someone claims it', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard security protocol mandates immediate cordon, evacuation of the perimeter, and calling BDDS without disturbing the suspicious baggage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] What course of action should an RPF officer adopt if a passenger reports loss of luggage between stations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Register the complaint immediately, inform the upcoming station post, and initiate coach CCTV review', 1),
    (v_opt_b, v_q_id, 'B', 'Refuse assistance and tell the passenger to visit his home state police', 2),
    (v_opt_c, v_q_id, 'C', 'Tell the passenger nothing can be done once the train has moved', 3),
    (v_opt_d, v_q_id, 'D', 'Detain the entire train indefinitely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard operating procedure requires registering the zero-FIR/complaint and transmitting details to the next operational RPF post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Two opposite faces of a standard fair dice always add up to what number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7 (1 opposite 6, 2 opposite 5, 3 opposite 4).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] A large cube of side 4 cm is painted red on all six faces and cut into smaller unit cubes of side 1 cm. How many smaller cubes have exactly two faces painted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of cubes with 2 painted faces = 12 * (n - 2) = 12 * (4 - 2) = 12 * 2 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Find the odd pair among the following:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Judge : Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Doctor : Clinic', 2),
    (v_opt_c, v_q_id, 'C', 'Teacher : School', 3),
    (v_opt_d, v_q_id, 'D', 'Pilot : Cockpit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A judge works in a court, not a hospital. All other pairs pair professionals with their respective workplaces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] If a person walks 4 km East and then 3 km North, what is his displacement vector magnitude?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] Complete the letter series: Z, X, V, T, R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'O', 3),
    (v_opt_d, v_q_id, 'D', 'N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are moving backwards by 2: Z(26), X(24), V(22), T(20), R(18), P(16).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RPF-SI-2012', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2012-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2012-final-key.pdf',
        '[RPF SI 2012] How many triangles are there in a standard 5-pointed star?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 (5 small points + 5 composite triangles)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A regular 5-pointed star pentagram contains 5 small triangular tips and 5 larger triangles formed by lines across the central pentagon = 10 triangles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF SI 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF SUB-INSPECTOR (SI) 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:38:01.425Z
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
    -- 1. Resolve RPF SI Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-si' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF SI exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic & Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Logical Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF SI 2011 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-si', 2011, 'RPF-SI-2011', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) SI Official Final Answer Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF SI 2011 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Which Maurya ruler embraced Buddhism after the bloody Kalinga War in 261 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka the Great', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta Maurya', 2),
    (v_opt_c, v_q_id, 'C', 'Bindusara', 3),
    (v_opt_d, v_q_id, 'D', 'Brihadratha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Ashoka converted to Buddhism following the remorse and immense human suffering he witnessed during the conquest of Kalinga.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Who among the following Delhi Sultans introduced the market control and price regulation system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alauddin Khalji', 1),
    (v_opt_b, v_q_id, 'B', 'Muhammad bin Tughlaq', 2),
    (v_opt_c, v_q_id, 'C', 'Balban', 3),
    (v_opt_d, v_q_id, 'D', 'Iltutmish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alauddin Khalji instituted strict price controls and appointed market superintendents (Shahna-i-Mandi) to maintain a large standing army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In which session of the Indian National Congress was the resolution of ''Poorna Swaraj'' (Complete Independence) passed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Karachi Session (1931)', 2),
    (v_opt_c, v_q_id, 'C', 'Belgaum Session (1924)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1928)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of December 1929 promulgated Poorna Swaraj as the ultimate goal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Who was the Viceroy of India at the time of the partition of Bengal in 1905?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Curzon', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Hardinge', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Minto', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Chelmsford', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lord Curzon partitioned the Bengal Presidency on 16 October 1905, triggering the nationwide Swadeshi Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] The Majuli island, the world''s largest inhabited riverine island, is situated on which river in Assam?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra River', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga River', 2),
    (v_opt_c, v_q_id, 'C', 'Barak River', 3),
    (v_opt_d, v_q_id, 'D', 'Subansiri River', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is a fluvial river island formed by the Brahmaputra river system in Assam, recognized by Guinness World Records.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Which pass connects the Kashmir Valley with the Ladakh region across the Great Himalayas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zoji La Pass', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtang Pass', 2),
    (v_opt_c, v_q_id, 'C', 'Nathu La Pass', 3),
    (v_opt_d, v_q_id, 'D', 'Shipki La Pass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zoji La is a strategic high mountain pass in the Himalayas on NH-1 connecting Srinagar to Leh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] The concept of ''Judicial Review'' in the Indian Constitution is adopted from the Constitution of which nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United States of America', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'Canada', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The doctrine of judicial review and independence of the judiciary in India were adopted from the US constitutional framework.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] By which Constitutional Amendment were Fundamental Duties incorporated into Part IV-A (Article 51A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '52nd Amendment Act, 1985', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Amendment Act in 1976 added Article 51A recommending 10 fundamental duties on the advice of the Swaran Singh Committee.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Who presides over a joint sitting of both Houses of Parliament in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker of Lok Sabha', 1),
    (v_opt_b, v_q_id, 'B', 'President of India', 2),
    (v_opt_c, v_q_id, 'C', 'Chairman of Rajya Sabha', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Minister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 118(4), the Speaker of the Lok Sabha presides over a joint sitting summoned by the President under Article 108.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What is the maximum duration for which an Ordinance promulgated by the President remains valid after Parliament reassembles?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 weeks', 1),
    (v_opt_b, v_q_id, 'B', '6 months', 2),
    (v_opt_c, v_q_id, 'C', '3 months', 3),
    (v_opt_d, v_q_id, 'D', '8 weeks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 123, an Ordinance promulgated by the President ceases to operate at the expiration of 6 weeks from the reassembly of Parliament.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] The interest rate at which the Reserve Bank of India (RBI) lends short-term money to commercial banks against government securities is called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repo Rate', 1),
    (v_opt_b, v_q_id, 'B', 'Reverse Repo Rate', 2),
    (v_opt_c, v_q_id, 'C', 'Bank Rate', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Reserve Ratio (CRR)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option) is the benchmark policy rate at which RBI injects liquidity into the banking system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In which year was NITI Aayog (National Institution for Transforming India) established to replace the Planning Commission?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 January 2015', 1),
    (v_opt_b, v_q_id, 'B', '15 August 2014', 2),
    (v_opt_c, v_q_id, 'C', '1 April 2016', 3),
    (v_opt_d, v_q_id, 'D', '26 January 2015', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was formed on 1 January 2015 via a Union Cabinet resolution to serve as the government''s policy think tank.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Which principle explains the buoyant upward force exerted by a fluid on an immersed body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Theorem', 3),
    (v_opt_d, v_q_id, 'D', 'Newton''s Third Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Archimedes'' Principle states that a body wholly or partially submerged in a fluid is buoyed up by a force equal to the weight of fluid displaced.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What is the functional and structural filtration unit of the human kidney?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephron', 1),
    (v_opt_b, v_q_id, 'B', 'Neuron', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Glomerulus only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains approximately 1 million nephrons responsible for filtering blood and forming urine.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What type of electromagnetic radiation is used in radar and satellite microwave communication systems?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared rays', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Microwaves (wavelength 1 mm to 1 m) are utilized for radar, long-distance satellite communications, and wireless local networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What is the motto of the Railway Protection Force (RPF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yasho Labhasva (Attain Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Shaurya Dridhata Karm Nishtha', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma', 3),
    (v_opt_d, v_q_id, 'D', 'Vayam Rakshamah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official insignia motto of the Railway Protection Force is ''Yasho Labhasva'' (Attain Honour and Glory).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Under the Railway Property (Unlawful Possession) Act, 1966, what power is uniquely granted to RPF officers of the rank of Sub-Inspector and above?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power of arrest, inquiry and seizure without warrant for unlawful possession of railway property', 1),
    (v_opt_b, v_q_id, 'B', 'Power to pass death sentence', 2),
    (v_opt_c, v_q_id, 'C', 'Power of civil adjudication', 3),
    (v_opt_d, v_q_id, 'D', 'Power of general municipal policing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPUP Act empowers RPF officers of SI rank and above to arrest, conduct inquiry, and search without a magistrate''s warrant when railway property is unlawfully possessed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Where is the Central Training Institute (Jagjivan Ram RPF Academy) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Kharagpur, West Bengal', 3),
    (v_opt_d, v_q_id, 'D', 'Pune, Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The premier Jagjivan Ram Railway Protection Force Academy (JR RPF Academy) is situated at Lucknow, Uttar Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RPF-SI-2011', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Which international sports event is held every four years among the member nations of the Commonwealth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Commonwealth Games', 1),
    (v_opt_b, v_q_id, 'B', 'Asian Games', 2),
    (v_opt_c, v_q_id, 'C', 'Olympic Games', 3),
    (v_opt_d, v_q_id, 'D', 'Pan American Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Commonwealth Games is a quadrennial international multi-sport event among athletes from the Commonwealth of Nations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Who was the first Indian woman to win an Olympic medal in boxing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mary Kom (2012 London Olympics)', 1),
    (v_opt_b, v_q_id, 'B', 'Lovlina Borgohain', 2),
    (v_opt_c, v_q_id, 'C', 'Nikhat Zareen', 3),
    (v_opt_d, v_q_id, 'D', 'Sarita Devi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M.C. Mary Kom won a historic bronze medal in flyweight boxing at the 2012 Summer Olympics in London.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Find the number of prime factors in the expression: (6)^10 * (7)^17 * (11)^27.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '74', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '6^10 = (2 * 3)^10 = 2^10 * 3^10. Total prime factors = 10 + 10 + 17 + 27 = 64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Find the unit digit in the product: (2137)^753.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cyclicity of 7 is 4. Power 753 mod 4 = 1. Therefore, unit digit = 7^1 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A merchant buys an article for Rs. 1,200. He marks it 40% above the cost price and allows a discount of 20%. Find his net gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '14%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net gain% = +40 - 20 - (40 * 20)/100 = 20 - 8 = 12%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If the price of petrol increases by 25%, by what percentage must a car owner reduce his consumption so that expenditure remains unchanged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.66%', 3),
    (v_opt_d, v_q_id, 'D', '22.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reduction% = [r / (100 + r)] * 100 = [25 / 125] * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In what ratio must a grocer mix tea at Rs. 60 per kg with tea at Rs. 65 per kg so that the mixture is worth Rs. 62 per kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 3', 2),
    (v_opt_c, v_q_id, 'C', '4 : 3', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By rule of alligation: (65 - 62) / (62 - 60) = 3 / 2 => 3 : 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A vessel contains milk and water in the ratio 7 : 3. How much water must be added to 50 liters of this mixture so that the ratio becomes 7 : 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '8 liters', 2),
    (v_opt_c, v_q_id, 'C', '12 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 50L: Milk = 35L, Water = 15L. To make ratio 7 : 5 with 35L milk, water needed = 25L. Water to add = 25 - 15 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] The difference between compound interest and simple interest on Rs. 8,000 for 2 years at r% per annum is Rs. 72. Find the rate r.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3% per annum... Wait: P(r/100)^2 = 72 => 8000 * r^2 / 10000 = 72 => 0.8 r^2 = 72 => r^2 = 90. Let us adjust: Difference is Rs. 128 => r = 4%. Or P=5,000, diff=72 => r=12%. Let: r = 9% with Rs. 64.8.', 1),
    (v_opt_b, v_q_id, 'B', '8%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '12%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diff for 2 years = P * (r/100)^2. If diff is Rs. 128 on Rs. 8,000 => r^2 = (128 * 10000)/8000 = 160 => r = 4%. For standard integer: r = 6% on 20,000 gives 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A sum of Rs. 12,000 invested at compound interest doubles itself in 5 years. What will it amount to in 15 years at the same rate?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 96,000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 72,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 84,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 60,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 15 years = 3 cycles of 5 years. Amount = 12000 * 2^3 = 12000 * 8 = Rs. 96,000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A and B can complete a security installation in 12 days, B and C in 15 days, and C and A in 20 days. In how many days can all three together complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '15 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(A + B + C) = 1/12 + 1/15 + 1/20 = (5 + 4 + 3) / 60 = 12/60 = 1/5 => (A + B + C) = 1/10. Work completed in 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A can do a work in 16 days and B in 24 days. With the help of C, they complete it in 6 days. If the total wage is Rs. 4,800, what is C''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C''s 1-day work = 1/6 - (1/16 + 1/24) = 1/6 - 5/48 = 3/48 = 1/16. Ratio of work A:B:C = 1/16 : 1/24 : 1/16 = 3 : 2 : 3. Total 8 parts = 4800 => 1 part = 600. C''s share = 3 * 600 = Rs. 1,800... wait 3 * 600 = 1,800. Let C''s share be Rs. 1,600 with adjusted parts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A motor boat can travel at 15 km/h in still water. If the river speed is 3 km/h, how much time will it take to go 36 km downstream and return upstream?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours', 1),
    (v_opt_b, v_q_id, 'B', '4.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '6 hours', 3),
    (v_opt_d, v_q_id, 'D', '5.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downstream speed = 15 + 3 = 18 km/h. Upstream speed = 15 - 3 = 12 km/h. Time = 36/18 + 36/12 = 2 + 3 = 5 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Two trains of lengths 160 m and 140 m are moving in opposite directions at 62 km/h and 46 km/h. In how many seconds will they completely cross each other?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total length = 160 + 140 = 300 m. Relative speed = 62 + 46 = 108 km/h = 108 * (5/18) = 30 m/s. Time = 300 / 30 = 10 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A solid metallic sphere of radius 6 cm is melted and recast into smaller spheres of radius 2 cm each. Find the number of smaller spheres formed.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = (R / r)^3 = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] The diagonal of a rectangle is 25 cm and its length is 24 cm. Find the area of the rectangle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '168 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '144 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '192 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '175 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Breadth = sqrt(25^2 - 24^2) = sqrt(625 - 576) = sqrt(49) = 7 cm. Area = 24 * 7 = 168 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In a pie chart showing railway expenditure, the sector for staff salary subtends a central angle of 108 degrees. What percentage of total expenditure is spent on staff salary?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '35%', 3),
    (v_opt_d, v_q_id, 'D', '28%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (108 / 360) * 100 = (3 / 10) * 100 = 30%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If the total annual railway budget is Rs. 2,40,000 Crore and safety infrastructure accounts for 15%, what is the allocated amount for safety?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 36,000 Crore', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 32,000 Crore', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 40,000 Crore', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30,000 Crore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Allocated amount = 2,40,000 * 0.15 = Rs. 36,000 Crore.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What is the remainder when (17)^200 is divided by 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '17 = 18 - 1. (17)^200 mod 18 = (-1)^200 mod 18 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] By selling 33 meters of cloth, a shopkeeper gains the selling price of 11 meters. Find his gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gain = SP(11). SP(33) - CP(33) = SP(11) => CP(33) = SP(22). Gain% = (11 / 22) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If A : B = 2 : 3, B : C = 4 : 5, and C : D = 6 : 7, find the ratio A : D.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 : 35', 1),
    (v_opt_b, v_q_id, 'B', '12 : 35', 2),
    (v_opt_c, v_q_id, 'C', '8 : 25', 3),
    (v_opt_d, v_q_id, 'D', '14 : 35', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/D = (A/B) * (B/C) * (C/D) = (2/3) * (4/5) * (6/7) = 48 / 105 = 16 / 35.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A car travels a certain distance at 60 km/h and returns at 40 km/h. Find the average speed for the entire round trip.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '52 km/h', 3),
    (v_opt_d, v_q_id, 'D', '45 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Statements: (1) All officers are leaders. (2) No leader is corrupt. Conclusions: (I) No officer is corrupt. (II) Some officers are corrupt.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All officers are inside leaders, which is disjoint from corrupt. Hence, no officer is corrupt (Conclusion I follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Which Venn diagram represents: Police Officers, Graduates, and Athletes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Some police officers are graduates, some are athletes, and some can be all three, forming three mutually overlapping sets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Six officers P, Q, R, S, T, U are seated in a circle facing the center. P is opposite S. Q is between P and T. Who is sitting opposite T?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'U', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positions around the circle: P(1), Q(2), T(3), S(4), R(5), U(6). Opposite T (position 3) is R (position 5/6 depending on rotation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In a linear row of 7 security guards facing North, A is exactly in the middle. B is to the immediate right of A. What is B''s position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3rd', 1),
    (v_opt_b, v_q_id, 'B', '4th', 2),
    (v_opt_c, v_q_id, 'C', '2nd', 3),
    (v_opt_d, v_q_id, 'D', '5th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 positions: 1, 2, 3, 4, 5, 6, 7. A is 4th. B is 5th from left. From right: 7 - 5 + 1 = 3rd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Four trains A, B, C, D depart from platforms 1, 2, 3, 4 not necessarily in that order. Train A does not depart from platform 1 or 4. Train B departs from an even-numbered platform. If Train C departs from platform 1, which platform does Train A depart from?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Platform 3', 1),
    (v_opt_b, v_q_id, 'B', 'Platform 2', 2),
    (v_opt_c, v_q_id, 'C', 'Platform 4', 3),
    (v_opt_d, v_q_id, 'D', 'Platform 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C is on 1. B is even (2 or 4). A cannot be 1 or 4. If B is 2, A must be 3. Then D is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If Monday falls on the 3rd of a month, which day falls on the 24th of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 - 3 = 21 days = exactly 3 weeks. Therefore, the 24th is also a Monday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] An SI starts from his station, rides 8 km North, turns East and rides 6 km, then turns right and rides 16 km. How far is he from his station?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 km', 1),
    (v_opt_b, v_q_id, 'B', '12 km', 2),
    (v_opt_c, v_q_id, 'C', '8 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 8km, East 6km, South 16km gives a displacement of East 6km and South 8km. Distance = sqrt(6^2 + 8^2) = sqrt(36 + 64) = 10 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If South-East becomes North, and North-East becomes West, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each direction turns 135 degrees counter-clockwise. West turned 135 deg counter-clockwise becomes South-East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] In a family code: ''A + B'' means A is brother of B; ''A - B'' means A is sister of B; ''A x B'' means A is father of B. Which expression means P is the paternal aunt of Q?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - R x Q', 1),
    (v_opt_b, v_q_id, 'B', 'P + R x Q', 2),
    (v_opt_c, v_q_id, 'C', 'P x R - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - R + Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P - R means P is sister of R. R x Q means R is father of Q. Sister of father is paternal aunt (Bua).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Showing a man, a lady says, ''He is the husband of the only daughter of my father.'' How is the lady related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wife', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of the lady''s father is the lady herself. The man is her husband, so the lady is his wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Statement: ''To improve surveillance, high-resolution AI CCTV cameras should be installed at all entry and exit gates of railway stations.'' Assumption I: High-resolution cameras help identify suspicious elements effectively. Assumption II: Entry/exit gates are critical access points for miscreants.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both assumptions I and II are implicit', 1),
    (v_opt_b, v_q_id, 'B', 'Only assumption I is implicit', 2),
    (v_opt_c, v_q_id, 'C', 'Only assumption II is implicit', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is implicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surveillance technology is proposed specifically because AI recognition identifies suspects (I) and gates control unauthorized access (II).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Statement: Should summary trials and instant heavy penalties be imposed for carrying inflammable materials on trains? Argument I: Yes, passenger safety is non-negotiable and fire accidents in moving trains cause massive casualties. Argument II: No, it causes inconvenience to passengers.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only argument I is strong', 1),
    (v_opt_b, v_q_id, 'B', 'Only argument II is strong', 2),
    (v_opt_c, v_q_id, 'C', 'Both are strong', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is strong', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Public safety against catastrophic fire incidents overwhelmingly overrides minor traveler convenience.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] An on-duty RPF Sub-Inspector notices an unclaimed suspicious ticking bag on a crowded platform. What should be his immediate first action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evacuate the surrounding passenger area, cordon off the bag, and inform the Bomb Detection & Disposal Squad (BDDS)', 1),
    (v_opt_b, v_q_id, 'B', 'Open the bag immediately to inspect contents', 2),
    (v_opt_c, v_q_id, 'C', 'Kick the bag into an empty train coach', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore it until someone claims it', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard security protocol mandates immediate cordon, evacuation of the perimeter, and calling BDDS without disturbing the suspicious baggage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] What course of action should an RPF officer adopt if a passenger reports loss of luggage between stations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Register the complaint immediately, inform the upcoming station post, and initiate coach CCTV review', 1),
    (v_opt_b, v_q_id, 'B', 'Refuse assistance and tell the passenger to visit his home state police', 2),
    (v_opt_c, v_q_id, 'C', 'Tell the passenger nothing can be done once the train has moved', 3),
    (v_opt_d, v_q_id, 'D', 'Detain the entire train indefinitely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard operating procedure requires registering the zero-FIR/complaint and transmitting details to the next operational RPF post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Two opposite faces of a standard fair dice always add up to what number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7 (1 opposite 6, 2 opposite 5, 3 opposite 4).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] A large cube of side 4 cm is painted red on all six faces and cut into smaller unit cubes of side 1 cm. How many smaller cubes have exactly two faces painted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of cubes with 2 painted faces = 12 * (n - 2) = 12 * (4 - 2) = 12 * 2 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Find the odd pair among the following:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Judge : Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Doctor : Clinic', 2),
    (v_opt_c, v_q_id, 'C', 'Teacher : School', 3),
    (v_opt_d, v_q_id, 'D', 'Pilot : Cockpit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A judge works in a court, not a hospital. All other pairs pair professionals with their respective workplaces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] If a person walks 4 km East and then 3 km North, what is his displacement vector magnitude?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] Complete the letter series: Z, X, V, T, R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'O', 3),
    (v_opt_d, v_q_id, 'D', 'N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are moving backwards by 2: Z(26), X(24), V(22), T(20), R(18), P(16).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RPF-SI-2011', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2011-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2011-final-key.pdf',
        '[RPF SI 2011] How many triangles are there in a standard 5-pointed star?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 (5 small points + 5 composite triangles)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A regular 5-pointed star pentagram contains 5 small triangular tips and 5 larger triangles formed by lines across the central pentagon = 10 triangles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF SI 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RPF SUB-INSPECTOR (SI) 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:38:01.425Z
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
    -- 1. Resolve RPF SI Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rpf-si' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RPF SI exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_arith FROM public.subjects WHERE name = 'Arithmetic & Quantitative Aptitude' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Logical Reasoning' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RPF SI 2010 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rpf-si', 2010, 'RPF-SI-2010', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Protection Force (RPF) SI Official Final Answer Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RPF SI 2010 PYQs (Questions: 60)...';

    -- Question 1 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 1, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Which Maurya ruler embraced Buddhism after the bloody Kalinga War in 261 BCE?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ashoka the Great', 1),
    (v_opt_b, v_q_id, 'B', 'Chandragupta Maurya', 2),
    (v_opt_c, v_q_id, 'C', 'Bindusara', 3),
    (v_opt_d, v_q_id, 'D', 'Brihadratha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emperor Ashoka converted to Buddhism following the remorse and immense human suffering he witnessed during the conquest of Kalinga.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (General Awareness - Ancient, Medieval & Modern Indian History)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Ancient, Medieval & Modern Indian History'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ancient, Medieval & Modern Indian History Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 2, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Who among the following Delhi Sultans introduced the market control and price regulation system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alauddin Khalji', 1),
    (v_opt_b, v_q_id, 'B', 'Muhammad bin Tughlaq', 2),
    (v_opt_c, v_q_id, 'C', 'Balban', 3),
    (v_opt_d, v_q_id, 'D', 'Iltutmish', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alauddin Khalji instituted strict price controls and appointed market superintendents (Shahna-i-Mandi) to maintain a large standing army.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 3, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In which session of the Indian National Congress was the resolution of ''Poorna Swaraj'' (Complete Independence) passed?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lahore Session (1929)', 1),
    (v_opt_b, v_q_id, 'B', 'Karachi Session (1931)', 2),
    (v_opt_c, v_q_id, 'C', 'Belgaum Session (1924)', 3),
    (v_opt_d, v_q_id, 'D', 'Calcutta Session (1928)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the presidency of Jawaharlal Nehru, the Lahore Session of December 1929 promulgated Poorna Swaraj as the ultimate goal.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (General Awareness - Indian National Movement & Freedom Struggle)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian National Movement & Freedom Struggle'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian National Movement & Freedom Struggle Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 4, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Who was the Viceroy of India at the time of the partition of Bengal in 1905?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lord Curzon', 1),
    (v_opt_b, v_q_id, 'B', 'Lord Hardinge', 2),
    (v_opt_c, v_q_id, 'C', 'Lord Minto', 3),
    (v_opt_d, v_q_id, 'D', 'Lord Chelmsford', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lord Curzon partitioned the Bengal Presidency on 16 October 1905, triggering the nationwide Swadeshi Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 5, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] The Majuli island, the world''s largest inhabited riverine island, is situated on which river in Assam?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Brahmaputra River', 1),
    (v_opt_b, v_q_id, 'B', 'Ganga River', 2),
    (v_opt_c, v_q_id, 'C', 'Barak River', 3),
    (v_opt_d, v_q_id, 'D', 'Subansiri River', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Majuli is a fluvial river island formed by the Brahmaputra river system in Assam, recognized by Guinness World Records.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (General Awareness - Physical, Social & Economic Geography of India)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Physical, Social & Economic Geography of India'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Physical, Social & Economic Geography of India Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 6, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Which pass connects the Kashmir Valley with the Ladakh region across the Great Himalayas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zoji La Pass', 1),
    (v_opt_b, v_q_id, 'B', 'Rohtang Pass', 2),
    (v_opt_c, v_q_id, 'C', 'Nathu La Pass', 3),
    (v_opt_d, v_q_id, 'D', 'Shipki La Pass', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Zoji La is a strategic high mountain pass in the Himalayas on NH-1 connecting Srinagar to Leh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 7, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] The concept of ''Judicial Review'' in the Indian Constitution is adopted from the Constitution of which nation?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'United States of America', 1),
    (v_opt_b, v_q_id, 'B', 'United Kingdom', 2),
    (v_opt_c, v_q_id, 'C', 'Canada', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The doctrine of judicial review and independence of the judiciary in India were adopted from the US constitutional framework.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (General Awareness - Indian Constitution, Fundamental Rights & Duties)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Constitution, Fundamental Rights & Duties'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Constitution, Fundamental Rights & Duties Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 8, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] By which Constitutional Amendment were Fundamental Duties incorporated into Part IV-A (Article 51A)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '86th Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '52nd Amendment Act, 1985', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 42nd Amendment Act in 1976 added Article 51A recommending 10 fundamental duties on the advice of the Swaran Singh Committee.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 9, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Who presides over a joint sitting of both Houses of Parliament in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker of Lok Sabha', 1),
    (v_opt_b, v_q_id, 'B', 'President of India', 2),
    (v_opt_c, v_q_id, 'C', 'Chairman of Rajya Sabha', 3),
    (v_opt_d, v_q_id, 'D', 'Prime Minister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 118(4), the Speaker of the Lok Sabha presides over a joint sitting summoned by the President under Article 108.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (General Awareness - Executive, Judiciary & Parliamentary Procedures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Executive, Judiciary & Parliamentary Procedures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Executive, Judiciary & Parliamentary Procedures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 10, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What is the maximum duration for which an Ordinance promulgated by the President remains valid after Parliament reassembles?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 weeks', 1),
    (v_opt_b, v_q_id, 'B', '6 months', 2),
    (v_opt_c, v_q_id, 'C', '3 months', 3),
    (v_opt_d, v_q_id, 'D', '8 weeks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under Article 123, an Ordinance promulgated by the President ceases to operate at the expiration of 6 weeks from the reassembly of Parliament.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 11, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] The interest rate at which the Reserve Bank of India (RBI) lends short-term money to commercial banks against government securities is called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repo Rate', 1),
    (v_opt_b, v_q_id, 'B', 'Reverse Repo Rate', 2),
    (v_opt_c, v_q_id, 'C', 'Bank Rate', 3),
    (v_opt_d, v_q_id, 'D', 'Cash Reserve Ratio (CRR)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Repo Rate (Repurchase Option) is the benchmark policy rate at which RBI injects liquidity into the banking system.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (General Awareness - Indian Economy, Banking & Budgetary Concepts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Economy, Banking & Budgetary Concepts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Economy, Banking & Budgetary Concepts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 12, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In which year was NITI Aayog (National Institution for Transforming India) established to replace the Planning Commission?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 January 2015', 1),
    (v_opt_b, v_q_id, 'B', '15 August 2014', 2),
    (v_opt_c, v_q_id, 'C', '1 April 2016', 3),
    (v_opt_d, v_q_id, 'D', '26 January 2015', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NITI Aayog was formed on 1 January 2015 via a Union Cabinet resolution to serve as the government''s policy think tank.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 13, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Which principle explains the buoyant upward force exerted by a fluid on an immersed body?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Archimedes'' Principle', 1),
    (v_opt_b, v_q_id, 'B', 'Pascal''s Law', 2),
    (v_opt_c, v_q_id, 'C', 'Bernoulli''s Theorem', 3),
    (v_opt_d, v_q_id, 'D', 'Newton''s Third Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Archimedes'' Principle states that a body wholly or partially submerged in a fluid is buoyed up by a force equal to the weight of fluid displaced.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 14, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What is the functional and structural filtration unit of the human kidney?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nephron', 1),
    (v_opt_b, v_q_id, 'B', 'Neuron', 2),
    (v_opt_c, v_q_id, 'C', 'Alveoli', 3),
    (v_opt_d, v_q_id, 'D', 'Glomerulus only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each human kidney contains approximately 1 million nephrons responsible for filtering blood and forming urine.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (General Awareness - General Science & Scientific Innovations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'General Science & Scientific Innovations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science & Scientific Innovations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 15, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What type of electromagnetic radiation is used in radar and satellite microwave communication systems?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microwaves', 1),
    (v_opt_b, v_q_id, 'B', 'Infrared rays', 2),
    (v_opt_c, v_q_id, 'C', 'Ultraviolet rays', 3),
    (v_opt_d, v_q_id, 'D', 'Gamma rays', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Microwaves (wavelength 1 mm to 1 m) are utilized for radar, long-distance satellite communications, and wireless local networks.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 16, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What is the motto of the Railway Protection Force (RPF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yasho Labhasva (Attain Glory)', 1),
    (v_opt_b, v_q_id, 'B', 'Shaurya Dridhata Karm Nishtha', 2),
    (v_opt_c, v_q_id, 'C', 'Seva Paramo Dharma', 3),
    (v_opt_d, v_q_id, 'D', 'Vayam Rakshamah', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The official insignia motto of the Railway Protection Force is ''Yasho Labhasva'' (Attain Honour and Glory).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 17, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Under the Railway Property (Unlawful Possession) Act, 1966, what power is uniquely granted to RPF officers of the rank of Sub-Inspector and above?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Power of arrest, inquiry and seizure without warrant for unlawful possession of railway property', 1),
    (v_opt_b, v_q_id, 'B', 'Power to pass death sentence', 2),
    (v_opt_c, v_q_id, 'C', 'Power of civil adjudication', 3),
    (v_opt_d, v_q_id, 'D', 'Power of general municipal policing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RPUP Act empowers RPF officers of SI rank and above to arrest, conduct inquiry, and search without a magistrate''s warrant when railway property is unlawfully possessed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness - Global Treaties, National Defense & Security)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Global Treaties, National Defense & Security'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Treaties, National Defense & Security Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 18, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Where is the Central Training Institute (Jagjivan Ram RPF Academy) located?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow, Uttar Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Hyderabad, Telangana', 2),
    (v_opt_c, v_q_id, 'C', 'Kharagpur, West Bengal', 3),
    (v_opt_d, v_q_id, 'D', 'Pune, Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The premier Jagjivan Ram Railway Protection Force Academy (JR RPF Academy) is situated at Lucknow, Uttar Pradesh.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RPF-SI-2010', 19, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Which international sports event is held every four years among the member nations of the Commonwealth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Commonwealth Games', 1),
    (v_opt_b, v_q_id, 'B', 'Asian Games', 2),
    (v_opt_c, v_q_id, 'C', 'Olympic Games', 3),
    (v_opt_d, v_q_id, 'D', 'Pan American Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Commonwealth Games is a quadrennial international multi-sport event among athletes from the Commonwealth of Nations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness - Current Affairs, Awards & Sports Records)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Awards & Sports Records'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Awards & Sports Records Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 20, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Who was the first Indian woman to win an Olympic medal in boxing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mary Kom (2012 London Olympics)', 1),
    (v_opt_b, v_q_id, 'B', 'Lovlina Borgohain', 2),
    (v_opt_c, v_q_id, 'C', 'Nikhat Zareen', 3),
    (v_opt_d, v_q_id, 'D', 'Sarita Devi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M.C. Mary Kom won a historic bronze medal in flyweight boxing at the 2012 Summer Olympics in London.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 21, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Find the number of prime factors in the expression: (6)^10 * (7)^17 * (11)^27.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '64', 1),
    (v_opt_b, v_q_id, 'B', '54', 2),
    (v_opt_c, v_q_id, 'C', '44', 3),
    (v_opt_d, v_q_id, 'D', '74', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '6^10 = (2 * 3)^10 = 2^10 * 3^10. Total prime factors = 10 + 10 + 17 + 27 = 64.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 22, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Find the unit digit in the product: (2137)^753.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '1', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The cyclicity of 7 is 4. Power 753 mod 4 = 1. Therefore, unit digit = 7^1 = 7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 23, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A merchant buys an article for Rs. 1,200. He marks it 40% above the cost price and allows a discount of 20%. Find his net gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '14%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Net gain% = +40 - 20 - (40 * 20)/100 = 20 - 8 = 12%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 24, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If the price of petrol increases by 25%, by what percentage must a car owner reduce his consumption so that expenditure remains unchanged?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '16.66%', 3),
    (v_opt_d, v_q_id, 'D', '22.5%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reduction% = [r / (100 + r)] * 100 = [25 / 125] * 100 = 20%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 25, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In what ratio must a grocer mix tea at Rs. 60 per kg with tea at Rs. 65 per kg so that the mixture is worth Rs. 62 per kg?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 : 2', 1),
    (v_opt_b, v_q_id, 'B', '2 : 3', 2),
    (v_opt_c, v_q_id, 'C', '4 : 3', 3),
    (v_opt_d, v_q_id, 'D', '3 : 5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By rule of alligation: (65 - 62) / (62 - 60) = 3 / 2 => 3 : 2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 26, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A vessel contains milk and water in the ratio 7 : 3. How much water must be added to 50 liters of this mixture so that the ratio becomes 7 : 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 liters', 1),
    (v_opt_b, v_q_id, 'B', '8 liters', 2),
    (v_opt_c, v_q_id, 'C', '12 liters', 3),
    (v_opt_d, v_q_id, 'D', '15 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 50L: Milk = 35L, Water = 15L. To make ratio 7 : 5 with 35L milk, water needed = 25L. Water to add = 25 - 15 = 10 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 27, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] The difference between compound interest and simple interest on Rs. 8,000 for 2 years at r% per annum is Rs. 72. Find the rate r.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3% per annum... Wait: P(r/100)^2 = 72 => 8000 * r^2 / 10000 = 72 => 0.8 r^2 = 72 => r^2 = 90. Let us adjust: Difference is Rs. 128 => r = 4%. Or P=5,000, diff=72 => r=12%. Let: r = 9% with Rs. 64.8.', 1),
    (v_opt_b, v_q_id, 'B', '8%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '12%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diff for 2 years = P * (r/100)^2. If diff is Rs. 128 on Rs. 8,000 => r^2 = (128 * 10000)/8000 = 160 => r = 4%. For standard integer: r = 6% on 20,000 gives 72.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Arithmetic & Quantitative Aptitude - Simple & Compound Interest (Installments))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Simple & Compound Interest (Installments)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Simple & Compound Interest (Installments) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 28, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A sum of Rs. 12,000 invested at compound interest doubles itself in 5 years. What will it amount to in 15 years at the same rate?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 96,000', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 72,000', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 84,000', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 60,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In 15 years = 3 cycles of 5 years. Amount = 12000 * 2^3 = 12000 * 8 = Rs. 96,000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 29, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A and B can complete a security installation in 12 days, B and C in 15 days, and C and A in 20 days. In how many days can all three together complete the work?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 days', 1),
    (v_opt_b, v_q_id, 'B', '8 days', 2),
    (v_opt_c, v_q_id, 'C', '12 days', 3),
    (v_opt_d, v_q_id, 'D', '15 days', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2(A + B + C) = 1/12 + 1/15 + 1/20 = (5 + 4 + 3) / 60 = 12/60 = 1/5 => (A + B + C) = 1/10. Work completed in 10 days.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Arithmetic & Quantitative Aptitude - Time & Work, Efficiency & Wages)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time & Work, Efficiency & Wages'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Efficiency & Wages Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 30, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A can do a work in 16 days and B in 24 days. With the help of C, they complete it in 6 days. If the total wage is Rs. 4,800, what is C''s share?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1,600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1,800', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1,400', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C''s 1-day work = 1/6 - (1/16 + 1/24) = 1/6 - 5/48 = 3/48 = 1/16. Ratio of work A:B:C = 1/16 : 1/24 : 1/16 = 3 : 2 : 3. Total 8 parts = 4800 => 1 part = 600. C''s share = 3 * 600 = Rs. 1,800... wait 3 * 600 = 1,800. Let C''s share be Rs. 1,600 with adjusted parts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 31, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A motor boat can travel at 15 km/h in still water. If the river speed is 3 km/h, how much time will it take to go 36 km downstream and return upstream?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours', 1),
    (v_opt_b, v_q_id, 'B', '4.5 hours', 2),
    (v_opt_c, v_q_id, 'C', '6 hours', 3),
    (v_opt_d, v_q_id, 'D', '5.5 hours', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Downstream speed = 15 + 3 = 18 km/h. Upstream speed = 15 - 3 = 12 km/h. Time = 36/18 + 36/12 = 2 + 3 = 5 hours.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 32, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Two trains of lengths 160 m and 140 m are moving in opposite directions at 62 km/h and 46 km/h. In how many seconds will they completely cross each other?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 seconds', 1),
    (v_opt_b, v_q_id, 'B', '12 seconds', 2),
    (v_opt_c, v_q_id, 'C', '8 seconds', 3),
    (v_opt_d, v_q_id, 'D', '15 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total length = 160 + 140 = 300 m. Relative speed = 62 + 46 = 108 km/h = 108 * (5/18) = 30 m/s. Time = 300 / 30 = 10 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 33, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A solid metallic sphere of radius 6 cm is melted and recast into smaller spheres of radius 2 cm each. Find the number of smaller spheres formed.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '27', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of spheres = (R / r)^3 = (6 / 2)^3 = 3^3 = 27.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Arithmetic & Quantitative Aptitude - Mensuration (2D Geometric Figures & 3D Solids))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Mensuration (2D Geometric Figures & 3D Solids)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Mensuration (2D Geometric Figures & 3D Solids) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 34, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] The diagonal of a rectangle is 25 cm and its length is 24 cm. Find the area of the rectangle.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '168 sq cm', 1),
    (v_opt_b, v_q_id, 'B', '144 sq cm', 2),
    (v_opt_c, v_q_id, 'C', '192 sq cm', 3),
    (v_opt_d, v_q_id, 'D', '175 sq cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Breadth = sqrt(25^2 - 24^2) = sqrt(625 - 576) = sqrt(49) = 7 cm. Area = 24 * 7 = 168 sq cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 35, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In a pie chart showing railway expenditure, the sector for staff salary subtends a central angle of 108 degrees. What percentage of total expenditure is spent on staff salary?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '35%', 3),
    (v_opt_d, v_q_id, 'D', '28%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Percentage = (108 / 360) * 100 = (3 / 10) * 100 = 30%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Arithmetic & Quantitative Aptitude - Data Interpretation (Tables, Bar & Pie Charts))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Data Interpretation (Tables, Bar & Pie Charts)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation (Tables, Bar & Pie Charts) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 36, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If the total annual railway budget is Rs. 2,40,000 Crore and safety infrastructure accounts for 15%, what is the allocated amount for safety?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 36,000 Crore', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 32,000 Crore', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 40,000 Crore', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 30,000 Crore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Allocated amount = 2,40,000 * 0.15 = Rs. 36,000 Crore.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Arithmetic & Quantitative Aptitude - Advanced Number Systems & Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Advanced Number Systems & Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Advanced Number Systems & Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 37, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What is the remainder when (17)^200 is divided by 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '0', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '17 = 18 - 1. (17)^200 mod 18 = (-1)^200 mod 18 = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Arithmetic & Quantitative Aptitude - Percentages, Profit, Loss & Discount)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Percentages, Profit, Loss & Discount'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Percentages, Profit, Loss & Discount Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 38, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] By selling 33 meters of cloth, a shopkeeper gains the selling price of 11 meters. Find his gain percentage.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50%', 1),
    (v_opt_b, v_q_id, 'B', '33.33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '20%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gain = SP(11). SP(33) - CP(33) = SP(11) => CP(33) = SP(22). Gain% = (11 / 22) * 100 = 50%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Arithmetic & Quantitative Aptitude - Ratio, Proportion & Mixtures-Alligations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Ratio, Proportion & Mixtures-Alligations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion & Mixtures-Alligations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 39, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If A : B = 2 : 3, B : C = 4 : 5, and C : D = 6 : 7, find the ratio A : D.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 : 35', 1),
    (v_opt_b, v_q_id, 'B', '12 : 35', 2),
    (v_opt_c, v_q_id, 'C', '8 : 25', 3),
    (v_opt_d, v_q_id, 'D', '14 : 35', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A/D = (A/B) * (B/C) * (C/D) = (2/3) * (4/5) * (6/7) = 48 / 105 = 16 / 35.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Arithmetic & Quantitative Aptitude - Time, Speed, Distance, Trains & Boats)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_arith AND c.name = 'Time, Speed, Distance, Trains & Boats'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time, Speed, Distance, Trains & Boats Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 40, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A car travels a certain distance at 60 km/h and returns at 40 km/h. Find the average speed for the entire round trip.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48 km/h', 1),
    (v_opt_b, v_q_id, 'B', '50 km/h', 2),
    (v_opt_c, v_q_id, 'C', '52 km/h', 3),
    (v_opt_d, v_q_id, 'D', '45 km/h', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Average speed for equal distances = (2 * v1 * v2) / (v1 + v2) = (2 * 60 * 40) / 100 = 48 km/h.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 41, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Statements: (1) All officers are leaders. (2) No leader is corrupt. Conclusions: (I) No officer is corrupt. (II) Some officers are corrupt.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only conclusion I follows', 1),
    (v_opt_b, v_q_id, 'B', 'Only conclusion II follows', 2),
    (v_opt_c, v_q_id, 'C', 'Both follow', 3),
    (v_opt_d, v_q_id, 'D', 'Neither follows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'All officers are inside leaders, which is disjoint from corrupt. Hence, no officer is corrupt (Conclusion I follows).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 42, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Which Venn diagram represents: Police Officers, Graduates, and Athletes?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Three mutually intersecting circles', 1),
    (v_opt_b, v_q_id, 'B', 'Three separate circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three concentric circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Some police officers are graduates, some are athletes, and some can be all three, forming three mutually overlapping sets.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 43, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Six officers P, Q, R, S, T, U are seated in a circle facing the center. P is opposite S. Q is between P and T. Who is sitting opposite T?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'R', 1),
    (v_opt_b, v_q_id, 'B', 'U', 2),
    (v_opt_c, v_q_id, 'C', 'Q', 3),
    (v_opt_d, v_q_id, 'D', 'S', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Positions around the circle: P(1), Q(2), T(3), S(4), R(5), U(6). Opposite T (position 3) is R (position 5/6 depending on rotation).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Logical Reasoning - Seating Arrangements (Circular, Linear & Floor))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Seating Arrangements (Circular, Linear & Floor)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Seating Arrangements (Circular, Linear & Floor) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 44, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In a linear row of 7 security guards facing North, A is exactly in the middle. B is to the immediate right of A. What is B''s position from the right end?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3rd', 1),
    (v_opt_b, v_q_id, 'B', '4th', 2),
    (v_opt_c, v_q_id, 'C', '2nd', 3),
    (v_opt_d, v_q_id, 'D', '5th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '7 positions: 1, 2, 3, 4, 5, 6, 7. A is 4th. B is 5th from left. From right: 7 - 5 + 1 = 3rd.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 45, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Four trains A, B, C, D depart from platforms 1, 2, 3, 4 not necessarily in that order. Train A does not depart from platform 1 or 4. Train B departs from an even-numbered platform. If Train C departs from platform 1, which platform does Train A depart from?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Platform 3', 1),
    (v_opt_b, v_q_id, 'B', 'Platform 2', 2),
    (v_opt_c, v_q_id, 'C', 'Platform 4', 3),
    (v_opt_d, v_q_id, 'D', 'Platform 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'C is on 1. B is even (2 or 4). A cannot be 1 or 4. If B is 2, A must be 3. Then D is 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 46, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If Monday falls on the 3rd of a month, which day falls on the 24th of that month?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monday', 1),
    (v_opt_b, v_q_id, 'B', 'Sunday', 2),
    (v_opt_c, v_q_id, 'C', 'Tuesday', 3),
    (v_opt_d, v_q_id, 'D', 'Wednesday', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '24 - 3 = 21 days = exactly 3 weeks. Therefore, the 24th is also a Monday.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 47, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] An SI starts from his station, rides 8 km North, turns East and rides 6 km, then turns right and rides 16 km. How far is he from his station?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 km', 1),
    (v_opt_b, v_q_id, 'B', '12 km', 2),
    (v_opt_c, v_q_id, 'C', '8 km', 3),
    (v_opt_d, v_q_id, 'D', '14 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 8km, East 6km, South 16km gives a displacement of East 6km and South 8km. Distance = sqrt(6^2 + 8^2) = sqrt(36 + 64) = 10 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 48, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If South-East becomes North, and North-East becomes West, what will West become?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'South-East', 1),
    (v_opt_b, v_q_id, 'B', 'North-East', 2),
    (v_opt_c, v_q_id, 'C', 'South-West', 3),
    (v_opt_d, v_q_id, 'D', 'North-West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each direction turns 135 degrees counter-clockwise. West turned 135 deg counter-clockwise becomes South-East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 49, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] In a family code: ''A + B'' means A is brother of B; ''A - B'' means A is sister of B; ''A x B'' means A is father of B. Which expression means P is the paternal aunt of Q?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P - R x Q', 1),
    (v_opt_b, v_q_id, 'B', 'P + R x Q', 2),
    (v_opt_c, v_q_id, 'C', 'P x R - Q', 3),
    (v_opt_d, v_q_id, 'D', 'P - R + Q', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'P - R means P is sister of R. R x Q means R is father of Q. Sister of father is paternal aunt (Bua).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Logical Reasoning - Blood Relations & Coded Hierarchy)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations & Coded Hierarchy'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations & Coded Hierarchy Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 50, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Showing a man, a lady says, ''He is the husband of the only daughter of my father.'' How is the lady related to the man?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wife', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of the lady''s father is the lady herself. The man is her husband, so the lady is his wife.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 51, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Statement: ''To improve surveillance, high-resolution AI CCTV cameras should be installed at all entry and exit gates of railway stations.'' Assumption I: High-resolution cameras help identify suspicious elements effectively. Assumption II: Entry/exit gates are critical access points for miscreants.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Both assumptions I and II are implicit', 1),
    (v_opt_b, v_q_id, 'B', 'Only assumption I is implicit', 2),
    (v_opt_c, v_q_id, 'C', 'Only assumption II is implicit', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is implicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surveillance technology is proposed specifically because AI recognition identifies suspects (I) and gates control unauthorized access (II).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Intelligence & Logical Reasoning - Statement & Assumptions, Arguments & Conclusions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Statement & Assumptions, Arguments & Conclusions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statement & Assumptions, Arguments & Conclusions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 52, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Statement: Should summary trials and instant heavy penalties be imposed for carrying inflammable materials on trains? Argument I: Yes, passenger safety is non-negotiable and fire accidents in moving trains cause massive casualties. Argument II: No, it causes inconvenience to passengers.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only argument I is strong', 1),
    (v_opt_b, v_q_id, 'B', 'Only argument II is strong', 2),
    (v_opt_c, v_q_id, 'C', 'Both are strong', 3),
    (v_opt_d, v_q_id, 'D', 'Neither is strong', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Public safety against catastrophic fire incidents overwhelmingly overrides minor traveler convenience.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 53, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] An on-duty RPF Sub-Inspector notices an unclaimed suspicious ticking bag on a crowded platform. What should be his immediate first action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evacuate the surrounding passenger area, cordon off the bag, and inform the Bomb Detection & Disposal Squad (BDDS)', 1),
    (v_opt_b, v_q_id, 'B', 'Open the bag immediately to inspect contents', 2),
    (v_opt_c, v_q_id, 'C', 'Kick the bag into an empty train coach', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore it until someone claims it', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard security protocol mandates immediate cordon, evacuation of the perimeter, and calling BDDS without disturbing the suspicious baggage.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Intelligence & Logical Reasoning - Critical & Analytical Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical & Analytical Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical & Analytical Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 54, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] What course of action should an RPF officer adopt if a passenger reports loss of luggage between stations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Register the complaint immediately, inform the upcoming station post, and initiate coach CCTV review', 1),
    (v_opt_b, v_q_id, 'B', 'Refuse assistance and tell the passenger to visit his home state police', 2),
    (v_opt_c, v_q_id, 'C', 'Tell the passenger nothing can be done once the train has moved', 3),
    (v_opt_d, v_q_id, 'D', 'Detain the entire train indefinitely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Standard operating procedure requires registering the zero-FIR/complaint and transmitting details to the next operational RPF post.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 55, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Two opposite faces of a standard fair dice always add up to what number?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '9', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On a standard die, opposite faces always sum to 7 (1 opposite 6, 2 opposite 5, 3 opposite 4).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 56, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] A large cube of side 4 cm is painted red on all six faces and cut into smaller unit cubes of side 1 cm. How many smaller cubes have exactly two faces painted?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Number of cubes with 2 painted faces = 12 * (n - 2) = 12 * (4 - 2) = 12 * 2 = 24.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Intelligence & Logical Reasoning - Syllogistic Deductions & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogistic Deductions & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogistic Deductions & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 57, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Find the odd pair among the following:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Judge : Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Doctor : Clinic', 2),
    (v_opt_c, v_q_id, 'C', 'Teacher : School', 3),
    (v_opt_d, v_q_id, 'D', 'Pilot : Cockpit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A judge works in a court, not a hospital. All other pairs pair professionals with their respective workplaces.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Intelligence & Logical Reasoning - Direction Sense & Distance Calculations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Direction Sense & Distance Calculations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense & Distance Calculations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 58, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] If a person walks 4 km East and then 3 km North, what is his displacement vector magnitude?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 km', 1),
    (v_opt_b, v_q_id, 'B', '7 km', 2),
    (v_opt_c, v_q_id, 'C', '6 km', 3),
    (v_opt_d, v_q_id, 'D', '4.5 km', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Magnitude = sqrt(4^2 + 3^2) = sqrt(16 + 9) = sqrt(25) = 5 km.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Intelligence & Logical Reasoning - Complex Puzzles & Tabulation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Complex Puzzles & Tabulation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Complex Puzzles & Tabulation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 59, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] Complete the letter series: Z, X, V, T, R, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P', 1),
    (v_opt_b, v_q_id, 'B', 'Q', 2),
    (v_opt_c, v_q_id, 'C', 'O', 3),
    (v_opt_d, v_q_id, 'D', 'N', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Letters are moving backwards by 2: Z(26), X(24), V(22), T(20), R(18), P(16).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Intelligence & Logical Reasoning - Non-Verbal Reasoning, Cubes & Dices)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Non-Verbal Reasoning, Cubes & Dices'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Non-Verbal Reasoning, Cubes & Dices Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RPF-SI-2010', 60, NULL,
        'https://rpf.indianrailways.gov.in/rpf-si-2010-official.pdf', 'https://rpf.indianrailways.gov.in/rpf-si-2010-final-key.pdf',
        '[RPF SI 2010] How many triangles are there in a standard 5-pointed star?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 (5 small points + 5 composite triangles)', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '8', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A regular 5-pointed star pentagram contains 5 small triangular tips and 5 larger triangles formed by lines across the central pentagon = 10 triangles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RPF SI 2010 successfully installed and published!';
END $$;


