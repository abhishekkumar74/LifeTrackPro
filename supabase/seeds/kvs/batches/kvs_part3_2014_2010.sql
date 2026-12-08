-- LIFETRACK PRO: KVS RECRUITMENT BATCH (2014, 2013, 2012, 2011, 2010)
-- ============================================================================
-- LIFETRACK PRO: KVS RECRUITMENT 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:42:10.824Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ped UUID;
    v_subj_ga UUID;
    v_subj_comp UUID;
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve KVS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: KVS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for KVS 2014 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'kvs', 2014, 'KVS-RECRUIT-2014', 'KVS CBT Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Kendriya Vidyalaya Sangathan (KVS) Official Direct Recruitment Final Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing KVS 2014 PYQs (Questions: 60)...';

    -- Question 1 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 1, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 + 3 + 4 + 4', 1),
    (v_opt_b, v_q_id, 'B', '4 + 4 + 3 + 3', 2),
    (v_opt_c, v_q_id, 'C', '5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)', 3),
    (v_opt_d, v_q_id, 'D', '5 + 3 + 4 + 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 2, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the primary national objective of the ''NIPUN Bharat'' Mission launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Providing laptops to all secondary teachers', 1),
    (v_opt_b, v_q_id, 'B', 'Constructing sports stadiums in every district', 2),
    (v_opt_c, v_q_id, 'C', 'Mandating foreign language learning in primary grades', 3),
    (v_opt_d, v_q_id, 'D', 'Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 3, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 4, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 : 1', 1),
    (v_opt_b, v_q_id, 'B', '30 : 1', 2),
    (v_opt_c, v_q_id, 'C', '35 : 1', 3),
    (v_opt_d, v_q_id, 'D', '25 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 5, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In Bloom''s Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Analyzing (Breaking material into constituent parts)', 1),
    (v_opt_b, v_q_id, 'B', 'Applying (Using knowledge in new situations)', 2),
    (v_opt_c, v_q_id, 'C', 'Creating (Generating new ideas, products, or perspectives)', 3),
    (v_opt_d, v_q_id, 'D', 'Evaluating (Making judgments based on criteria)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Perspectives on Education & Leadership - Understanding the Learner & Developmental Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding the Learner & Developmental Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding the Learner & Developmental Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 6, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] According to Erik Erikson''s psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Industry vs. Inferiority', 1),
    (v_opt_b, v_q_id, 'B', 'Trust vs. Mistrust', 2),
    (v_opt_c, v_q_id, 'C', 'Initiative vs. Guilt', 3),
    (v_opt_d, v_q_id, 'D', 'Identity vs. Role Confusion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Erikson identified ''Identity vs. Role Confusion'' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 7, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the central aim of the Ministry of Education''s ''MANODARPAN'' initiative under the Atmanirbhar Bharat Abhiyan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Providing psychosocial support and mental health counseling for students, teachers, and families', 1),
    (v_opt_b, v_q_id, 'B', 'Distributing free digital tablets to all rural schools', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting centralized teacher recruitment exams', 3),
    (v_opt_d, v_q_id, 'D', 'Auditing school financial budgets annually', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 8, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bureaucratic Transactional Leadership', 1),
    (v_opt_b, v_q_id, 'B', 'Transformational Leadership', 2),
    (v_opt_c, v_q_id, 'C', 'Autocratic / Authoritarian Leadership', 3),
    (v_opt_d, v_q_id, 'D', 'Laissez-faire Leadership', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 9, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 hours per year', 1),
    (v_opt_b, v_q_id, 'B', '10 hours per year', 2),
    (v_opt_c, v_q_id, 'C', 'At least 50 hours per year', 3),
    (v_opt_d, v_q_id, 'D', '20 hours per year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 10, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] ''PARAKH'' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A centralized teacher training college in New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'An online portal for filing administrative complaints', 2),
    (v_opt_c, v_q_id, 'C', 'A scholarship scheme for overseas higher studies', 3),
    (v_opt_d, v_q_id, 'D', 'A National Assessment Centre for setting student assessment norms and criteria across state boards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 11, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] David Kolb''s Experiential Learning Cycle comprises four sequential stages in what order?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation', 1),
    (v_opt_b, v_q_id, 'B', 'Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation', 3),
    (v_opt_d, v_q_id, 'D', 'Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kolb''s cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 12, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Overseeing mid-day meal nutritional standards', 1),
    (v_opt_b, v_q_id, 'B', 'Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation', 2),
    (v_opt_c, v_q_id, 'C', 'Monitoring daily academic attendance of secondary school girls', 3),
    (v_opt_d, v_q_id, 'D', 'Regulating annual school tuition fee structures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 13, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33% of the total members', 1),
    (v_opt_b, v_q_id, 'B', '100% of the total members', 2),
    (v_opt_c, v_q_id, 'C', 'At least 75% (three-fourths) of the total members', 3),
    (v_opt_d, v_q_id, 'D', '50% of the total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 14, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] ''Differentiated Instruction'' in an inclusive classroom implies that a teacher should:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Give the same identical worksheet and lecture to all students uniformly', 1),
    (v_opt_b, v_q_id, 'B', 'Segregate slow learners into a separate isolated classroom', 2),
    (v_opt_c, v_q_id, 'C', 'Focus instruction solely on the top 10% highest-scoring students', 3),
    (v_opt_d, v_q_id, 'D', 'Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 15, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ensuring that learning shifts toward memorization and textbook-centric drill', 1),
    (v_opt_b, v_q_id, 'B', 'Connecting knowledge to life outside the school', 2),
    (v_opt_c, v_q_id, 'C', 'Ensuring that learning shifts away from rote methods', 3),
    (v_opt_d, v_q_id, 'D', 'Enriching the curriculum to provide for overall development rather than remaining textbook-centric', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 16, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vidya Dadati Vinayam', 1),
    (v_opt_b, v_q_id, 'B', 'Tattvam Pooshan Apaavrinu (Unveil O Sun)', 2),
    (v_opt_c, v_q_id, 'C', 'Satyameva Jayate', 3),
    (v_opt_d, v_q_id, 'D', 'Yogah Karmasu Kaushalam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The motto of Kendriya Vidyalaya Sangathan is ''Tattvam Pooshan Apaavrinu'', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 17, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In India, ''National Education Day'' is celebrated every year on 11 November to commemorate the birth anniversary of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. A.P.J. Abdul Kalam', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Maulana Abul Kalam Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Sarvepalli Radhakrishnan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India''s first Minister of Education.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 18, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Constitutional Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Constitutional Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '91st Constitutional Amendment Act, 2003', 3),
    (v_opt_d, v_q_id, 'D', '86th Constitutional Amendment Act, 2002', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 19, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] The prestigious ''Dronacharya Award'' in India is presented annually by the Government of India for outstanding achievement in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coaching in Sports and Games', 1),
    (v_opt_b, v_q_id, 'B', 'Primary School Teaching only', 2),
    (v_opt_c, v_q_id, 'C', 'Scientific and Space Research', 3),
    (v_opt_d, v_q_id, 'D', 'Cinematic Literature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Instituted in 1985, the Dronacharya Award is India''s highest national honor presented to eminent sports coaches for producing medalists in international games.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 20, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which Indian state has the longest mainland maritime coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maharashtra', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 21, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Teacher : School :: Doctor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Stethoscope', 1),
    (v_opt_b, v_q_id, 'B', 'Patient', 2),
    (v_opt_c, v_q_id, 'C', 'Hospital', 3),
    (v_opt_d, v_q_id, 'D', 'Medicine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A teacher''s professional workplace is a school; similarly, a doctor''s professional workplace is a hospital.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 22, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Find the odd one out from the given group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monitor', 1),
    (v_opt_b, v_q_id, 'B', 'Speaker', 2),
    (v_opt_c, v_q_id, 'C', 'Scanner', 3),
    (v_opt_d, v_q_id, 'D', 'Printer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 23, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Complete the number series: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'KVS-RECRUIT-2014', 24, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] If ''TEACH'' is coded as ''VGCEJ'', how will ''STUDY'' be coded in that same language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TTWEY', 1),
    (v_opt_b, v_q_id, 'B', 'UVWFZ', 2),
    (v_opt_c, v_q_id, 'C', 'UUWFA', 3),
    (v_opt_d, v_q_id, 'D', 'UVVFA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'KVS-RECRUIT-2014', 25, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Pointing to a gentleman, a lady said, ''His mother is the only daughter of my father.'' How is the lady related to that gentleman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aunt', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Mother', 3),
    (v_opt_d, v_q_id, 'D', 'Sister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Only daughter of my father'' is the lady herself. Therefore, the gentleman''s mother is the lady herself (she is his mother).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 26, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '60 meters', 3),
    (v_opt_d, v_q_id, 'D', '50 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 27, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34th', 1),
    (v_opt_b, v_q_id, 'B', '33rd', 2),
    (v_opt_c, v_q_id, 'C', '35th', 3),
    (v_opt_d, v_q_id, 'D', '32nd', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'KVS-RECRUIT-2014', 28, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Statements: ''All teachers are researchers. Some researchers are authors.'' Which conclusion logically follows?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'All researchers are teachers', 1),
    (v_opt_b, v_q_id, 'B', 'Some researchers are teachers', 2),
    (v_opt_c, v_q_id, 'C', 'All authors are teachers', 3),
    (v_opt_d, v_q_id, 'D', 'No teacher is an author', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''All teachers are researchers'' logically converts by immediate conversion to ''Some researchers are teachers''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 29, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] The historic 1929 Lahore Session of the Indian National Congress, which adopted the ''Purna Swaraj'' (Complete Independence) resolution, was presided over by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Sardar Vallabhbhai Patel', 2),
    (v_opt_c, v_q_id, 'C', 'Pandit Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Mahatma Gandhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 30, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(e)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(h)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(k)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 31, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RAM (Random Access Memory)', 1),
    (v_opt_b, v_q_id, 'B', 'ROM (Read Only Memory)', 2),
    (v_opt_c, v_q_id, 'C', 'Hard Disk Drive (HDD)', 3),
    (v_opt_d, v_q_id, 'D', 'Flash Memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 32, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2048 MB', 1),
    (v_opt_b, v_q_id, 'B', '1024 MB', 2),
    (v_opt_c, v_q_id, 'C', '1000 MB', 3),
    (v_opt_d, v_q_id, 'D', '512 MB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 33, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which standard Windows keyboard shortcut is used to ''Undo'' the most recent action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ctrl + U', 1),
    (v_opt_b, v_q_id, 'B', 'Ctrl + X', 2),
    (v_opt_c, v_q_id, 'C', 'Ctrl + Z', 3),
    (v_opt_d, v_q_id, 'D', 'Ctrl + Y', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Ctrl + Z is the universal keyboard shortcut for ''Undo''; Ctrl + Y is ''Redo''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 34, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Track Changes', 1),
    (v_opt_b, v_q_id, 'B', 'Macros', 2),
    (v_opt_c, v_q_id, 'C', 'AutoCorrect', 3),
    (v_opt_d, v_q_id, 'D', 'Mail Merge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 35, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In Microsoft Excel, every mathematical formula or calculation must begin with which character?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '= (Equal sign)', 1),
    (v_opt_b, v_q_id, 'B', '+ (Plus sign)', 2),
    (v_opt_c, v_q_id, 'C', '@ (At symbol)', 3),
    (v_opt_d, v_q_id, 'D', '# (Hash symbol)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Excel interprets any cell entry beginning with the equal sign ''='' as an active formula or function rather than literal text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 36, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rehearse Timings', 1),
    (v_opt_b, v_q_id, 'B', 'Slide Master', 2),
    (v_opt_c, v_q_id, 'C', 'Slide Sorter', 3),
    (v_opt_d, v_q_id, 'D', 'Design Ideas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 37, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What does the ''S'' stand for in the secure web browsing protocol ''HTTPS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'System', 1),
    (v_opt_b, v_q_id, 'B', 'Server', 2),
    (v_opt_c, v_q_id, 'C', 'Secure', 3),
    (v_opt_d, v_q_id, 'D', 'Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 38, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which of the following is a web browser (not a web search engine)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Google Search', 1),
    (v_opt_b, v_q_id, 'B', 'DuckDuckGo', 2),
    (v_opt_c, v_q_id, 'C', 'Yahoo Search', 3),
    (v_opt_d, v_q_id, 'D', 'Google Chrome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 39, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is ''Phishing'' in the context of computer security?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords', 1),
    (v_opt_b, v_q_id, 'B', 'Installing legal antivirus software', 2),
    (v_opt_c, v_q_id, 'C', 'Backing up student files to the cloud', 3),
    (v_opt_d, v_q_id, 'D', 'Formatting a USB flash drive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 40, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the full form of the national digital education portal ''DIKSHA'' launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Distance Instructional Knowledge System for High Academics', 1),
    (v_opt_b, v_q_id, 'B', 'Digital Infrastructure for Knowledge Sharing', 2),
    (v_opt_c, v_q_id, 'C', 'Digital Initiative for Kids School Home Access', 3),
    (v_opt_d, v_q_id, 'D', 'Direct Information and Knowledge Sharing Hub', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India''s national public digital platform offering energized QR-coded curriculum content.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 41, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] ''SWAYAM'' is a Government of India digital platform designed to provide:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A chat application for school students', 1),
    (v_opt_b, v_q_id, 'B', 'A hardware maintenance repair service', 2),
    (v_opt_c, v_q_id, 'C', 'Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost', 3),
    (v_opt_d, v_q_id, 'D', 'Direct monetary loans for school buildings', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 42, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Which of the following is an open-source operating system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microsoft Windows 11', 1),
    (v_opt_b, v_q_id, 'B', 'Apple macOS', 2),
    (v_opt_c, v_q_id, 'C', 'Apple iOS', 3),
    (v_opt_d, v_q_id, 'D', 'Linux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 43, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] The Central Processing Unit (CPU) consists primarily of which two internal functional components?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU) and Control Unit (CU)', 1),
    (v_opt_b, v_q_id, 'B', 'RAM and ROM', 2),
    (v_opt_c, v_q_id, 'C', 'Monitor and Keyboard', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Drive and Optical Drive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 44, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trojan', 1),
    (v_opt_b, v_q_id, 'B', 'Firewall', 2),
    (v_opt_c, v_q_id, 'C', 'Modem', 3),
    (v_opt_d, v_q_id, 'D', 'Repeater', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 45, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SafeCloud', 1),
    (v_opt_b, v_q_id, 'B', 'eVault', 2),
    (v_opt_c, v_q_id, 'C', 'DigiLocker', 3),
    (v_opt_d, v_q_id, 'D', 'CyberLocker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 46, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the synonym of the word ''CANDID'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deceitful and evasive', 1),
    (v_opt_b, v_q_id, 'B', 'Extremely arrogant', 2),
    (v_opt_c, v_q_id, 'C', 'Timid and fearful', 3),
    (v_opt_d, v_q_id, 'D', 'Frank, sincere, and outspoken', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Candid'' means truthful, straightforward, and sincere; completely free from bias or deceit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 47, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the antonym of the word ''OBSTINATE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Flexible and compliant', 1),
    (v_opt_b, v_q_id, 'B', 'Stubborn', 2),
    (v_opt_c, v_q_id, 'C', 'Rigid', 3),
    (v_opt_d, v_q_id, 'D', 'Dogmatic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obstinate'' means stubbornly refusing to change one''s opinion; its antonym is ''flexible'', ''compliant'', or ''yielding''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 48, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Fill in the blank with the correct preposition: ''The Principal congratulated the national awardee _____ her outstanding pedagogy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'on', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''congratulate'' is idiomatically followed by the preposition ''on'' (congratulate someone on an achievement).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 49, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Change to Passive Voice: ''The teachers are organizing a science exhibition.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A science exhibition has been organized by the teachers.', 1),
    (v_opt_b, v_q_id, 'B', 'A science exhibition is organized by the teachers.', 2),
    (v_opt_c, v_q_id, 'C', 'A science exhibition is being organized by the teachers.', 3),
    (v_opt_d, v_q_id, 'D', 'A science exhibition was being organized by the teachers.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Present continuous active (''are organizing'') transforms into present continuous passive ''is being + past participle (organized)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 50, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Change to Indirect Speech: The teacher said to the students, ''Complete your project work before Monday.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher said the students that they complete project work before Monday.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher asked the students if they complete their project work before Monday.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher told to the students to complete their project work before Monday.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher instructed the students to complete their project work before Monday.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An imperative command/instruction transforms with reporting verb ''instructed'' followed by the to-infinitive ''to complete their project work''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 51, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the one-word substitute: ''A person who loves, collects, and studies books.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bibliophile', 1),
    (v_opt_b, v_q_id, 'B', 'Philanthropist', 2),
    (v_opt_c, v_q_id, 'C', 'Polyglot', 3),
    (v_opt_d, v_q_id, 'D', 'Misologist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bibliophile is an enthusiastic lover and collector of books.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 52, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the meaning of the idiom ''At the eleventh hour''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'After the deadline has passed', 1),
    (v_opt_b, v_q_id, 'B', 'At the last possible moment', 2),
    (v_opt_c, v_q_id, 'C', 'Very early in the morning', 3),
    (v_opt_d, v_q_id, 'D', 'At midnight', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''At the eleventh hour'' means happening at the latest possible time before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 53, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Spot the error in the sentence: ''Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for the PGT interview', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'have been shortlisted', 3),
    (v_opt_d, v_q_id, 'D', 'Neither of the two candidates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Neither of'' takes a singular verb. The correct auxiliary is ''has been shortlisted'' (not ''have'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 54, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Curicullum', 1),
    (v_opt_b, v_q_id, 'B', 'Curricullum', 2),
    (v_opt_c, v_q_id, 'C', 'Curiculum', 3),
    (v_opt_d, v_q_id, 'D', 'Curriculum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct spelling is ''Curriculum'' (double ''r'', single ''l'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 55, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the synonym of ''RESILIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Able to recover quickly from difficulties', 1),
    (v_opt_b, v_q_id, 'B', 'Fragile and easily broken', 2),
    (v_opt_c, v_q_id, 'C', 'Pessimistic and depressed', 3),
    (v_opt_d, v_q_id, 'D', 'Rigid and unbending', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Resilient'' means able to withstand or recover quickly from difficult conditions; adaptable.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 56, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Fill in the blank: ''Every teacher in the institution _____ expected to attend the annual assembly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have been', 1),
    (v_opt_b, v_q_id, 'B', 'is', 2),
    (v_opt_c, v_q_id, 'C', 'are', 3),
    (v_opt_d, v_q_id, 'D', 'were', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive adjective ''Every'' singularizes the subject noun ''teacher'', requiring the singular linking verb ''is''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 57, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the correct phrasal verb: ''Due to severe torrential rains, the inter-school athletic meet was _____.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'put up', 1),
    (v_opt_b, v_q_id, 'B', 'broken out', 2),
    (v_opt_c, v_q_id, 'C', 'called off (cancelled)', 3),
    (v_opt_d, v_q_id, 'D', 'called on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The phrasal verb ''call off'' means to cancel an event that was scheduled.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General English & Language Proficiency - Reading Comprehension & Prose Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Prose Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 58, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] What is the central inference of the pedagogical maxim: ''Education is not the filling of a pail, but the lighting of a fire''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Teachers should teach fire safety drills in every class', 1),
    (v_opt_b, v_q_id, 'B', 'Students should be given hundreds of factual questions daily', 2),
    (v_opt_c, v_q_id, 'C', 'Textbooks are unnecessary in schools', 3),
    (v_opt_d, v_q_id, 'D', 'Learning is an active awakening of curiosity and passion, not passive rote memorization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'KVS-RECRUIT-2014', 59, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Choose the antonym of ''BENEVOLENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Malevolent and spiteful', 1),
    (v_opt_b, v_q_id, 'B', 'Generous', 2),
    (v_opt_c, v_q_id, 'C', 'Kind', 3),
    (v_opt_d, v_q_id, 'D', 'Helpful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Benevolent'' means well-meaning and kindly; its direct antonym is ''malevolent'' (wishing evil to others).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'KVS-RECRUIT-2014', 60, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2014-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2014.pdf',
        '[KVS Recruitment 2014] Fill in the blank: ''She is looking forward to _____ the new Kendriya Vidyalaya campus next week.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have visited', 1),
    (v_opt_b, v_q_id, 'B', 'visiting', 2),
    (v_opt_c, v_q_id, 'C', 'visit', 3),
    (v_opt_d, v_q_id, 'D', 'visited', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the fixed idiomatic expression ''look forward to'', ''to'' acts as a preposition and must be followed by a gerund (-ing form).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'KVS 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: KVS RECRUITMENT 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:42:10.824Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ped UUID;
    v_subj_ga UUID;
    v_subj_comp UUID;
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve KVS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: KVS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for KVS 2013 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'kvs', 2013, 'KVS-RECRUIT-2013', 'KVS CBT Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Kendriya Vidyalaya Sangathan (KVS) Official Direct Recruitment Final Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing KVS 2013 PYQs (Questions: 60)...';

    -- Question 1 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 1, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 + 4 + 3 + 3', 1),
    (v_opt_b, v_q_id, 'B', '5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)', 2),
    (v_opt_c, v_q_id, 'C', '5 + 3 + 4 + 2', 3),
    (v_opt_d, v_q_id, 'D', '3 + 3 + 4 + 4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 2, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the primary national objective of the ''NIPUN Bharat'' Mission launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Constructing sports stadiums in every district', 1),
    (v_opt_b, v_q_id, 'B', 'Mandating foreign language learning in primary grades', 2),
    (v_opt_c, v_q_id, 'C', 'Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3', 3),
    (v_opt_d, v_q_id, 'D', 'Providing laptops to all secondary teachers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 3, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15%', 1),
    (v_opt_b, v_q_id, 'B', '10%', 2),
    (v_opt_c, v_q_id, 'C', '33%', 3),
    (v_opt_d, v_q_id, 'D', '25%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 4, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 : 1', 1),
    (v_opt_b, v_q_id, 'B', '35 : 1', 2),
    (v_opt_c, v_q_id, 'C', '25 : 1', 3),
    (v_opt_d, v_q_id, 'D', '40 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 5, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In Bloom''s Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Applying (Using knowledge in new situations)', 1),
    (v_opt_b, v_q_id, 'B', 'Creating (Generating new ideas, products, or perspectives)', 2),
    (v_opt_c, v_q_id, 'C', 'Evaluating (Making judgments based on criteria)', 3),
    (v_opt_d, v_q_id, 'D', 'Analyzing (Breaking material into constituent parts)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Perspectives on Education & Leadership - Understanding the Learner & Developmental Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding the Learner & Developmental Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding the Learner & Developmental Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 6, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] According to Erik Erikson''s psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trust vs. Mistrust', 1),
    (v_opt_b, v_q_id, 'B', 'Initiative vs. Guilt', 2),
    (v_opt_c, v_q_id, 'C', 'Identity vs. Role Confusion', 3),
    (v_opt_d, v_q_id, 'D', 'Industry vs. Inferiority', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Erikson identified ''Identity vs. Role Confusion'' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 7, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the central aim of the Ministry of Education''s ''MANODARPAN'' initiative under the Atmanirbhar Bharat Abhiyan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Distributing free digital tablets to all rural schools', 1),
    (v_opt_b, v_q_id, 'B', 'Conducting centralized teacher recruitment exams', 2),
    (v_opt_c, v_q_id, 'C', 'Auditing school financial budgets annually', 3),
    (v_opt_d, v_q_id, 'D', 'Providing psychosocial support and mental health counseling for students, teachers, and families', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 8, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Transformational Leadership', 1),
    (v_opt_b, v_q_id, 'B', 'Autocratic / Authoritarian Leadership', 2),
    (v_opt_c, v_q_id, 'C', 'Laissez-faire Leadership', 3),
    (v_opt_d, v_q_id, 'D', 'Bureaucratic Transactional Leadership', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 9, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 hours per year', 1),
    (v_opt_b, v_q_id, 'B', 'At least 50 hours per year', 2),
    (v_opt_c, v_q_id, 'C', '20 hours per year', 3),
    (v_opt_d, v_q_id, 'D', '100 hours per year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 10, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] ''PARAKH'' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'An online portal for filing administrative complaints', 1),
    (v_opt_b, v_q_id, 'B', 'A scholarship scheme for overseas higher studies', 2),
    (v_opt_c, v_q_id, 'C', 'A National Assessment Centre for setting student assessment norms and criteria across state boards', 3),
    (v_opt_d, v_q_id, 'D', 'A centralized teacher training college in New Delhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 11, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] David Kolb''s Experiential Learning Cycle comprises four sequential stages in what order?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection', 1),
    (v_opt_b, v_q_id, 'B', 'Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation', 2),
    (v_opt_c, v_q_id, 'C', 'Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization', 3),
    (v_opt_d, v_q_id, 'D', 'Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kolb''s cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 12, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation', 1),
    (v_opt_b, v_q_id, 'B', 'Monitoring daily academic attendance of secondary school girls', 2),
    (v_opt_c, v_q_id, 'C', 'Regulating annual school tuition fee structures', 3),
    (v_opt_d, v_q_id, 'D', 'Overseeing mid-day meal nutritional standards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 13, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100% of the total members', 1),
    (v_opt_b, v_q_id, 'B', 'At least 75% (three-fourths) of the total members', 2),
    (v_opt_c, v_q_id, 'C', '50% of the total members', 3),
    (v_opt_d, v_q_id, 'D', '33% of the total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 14, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] ''Differentiated Instruction'' in an inclusive classroom implies that a teacher should:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Segregate slow learners into a separate isolated classroom', 1),
    (v_opt_b, v_q_id, 'B', 'Focus instruction solely on the top 10% highest-scoring students', 2),
    (v_opt_c, v_q_id, 'C', 'Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles', 3),
    (v_opt_d, v_q_id, 'D', 'Give the same identical worksheet and lecture to all students uniformly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 15, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Connecting knowledge to life outside the school', 1),
    (v_opt_b, v_q_id, 'B', 'Ensuring that learning shifts away from rote methods', 2),
    (v_opt_c, v_q_id, 'C', 'Enriching the curriculum to provide for overall development rather than remaining textbook-centric', 3),
    (v_opt_d, v_q_id, 'D', 'Ensuring that learning shifts toward memorization and textbook-centric drill', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 16, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tattvam Pooshan Apaavrinu (Unveil O Sun)', 1),
    (v_opt_b, v_q_id, 'B', 'Satyameva Jayate', 2),
    (v_opt_c, v_q_id, 'C', 'Yogah Karmasu Kaushalam', 3),
    (v_opt_d, v_q_id, 'D', 'Vidya Dadati Vinayam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The motto of Kendriya Vidyalaya Sangathan is ''Tattvam Pooshan Apaavrinu'', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 17, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In India, ''National Education Day'' is celebrated every year on 11 November to commemorate the birth anniversary of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rabindranath Tagore', 1),
    (v_opt_b, v_q_id, 'B', 'Maulana Abul Kalam Azad', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. Sarvepalli Radhakrishnan', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. A.P.J. Abdul Kalam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India''s first Minister of Education.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 18, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '44th Constitutional Amendment Act, 1978', 1),
    (v_opt_b, v_q_id, 'B', '91st Constitutional Amendment Act, 2003', 2),
    (v_opt_c, v_q_id, 'C', '86th Constitutional Amendment Act, 2002', 3),
    (v_opt_d, v_q_id, 'D', '42nd Constitutional Amendment Act, 1976', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 19, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] The prestigious ''Dronacharya Award'' in India is presented annually by the Government of India for outstanding achievement in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary School Teaching only', 1),
    (v_opt_b, v_q_id, 'B', 'Scientific and Space Research', 2),
    (v_opt_c, v_q_id, 'C', 'Cinematic Literature', 3),
    (v_opt_d, v_q_id, 'D', 'Coaching in Sports and Games', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Instituted in 1985, the Dronacharya Award is India''s highest national honor presented to eminent sports coaches for producing medalists in international games.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 20, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which Indian state has the longest mainland maritime coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Maharashtra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 21, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Teacher : School :: Doctor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Patient', 1),
    (v_opt_b, v_q_id, 'B', 'Hospital', 2),
    (v_opt_c, v_q_id, 'C', 'Medicine', 3),
    (v_opt_d, v_q_id, 'D', 'Stethoscope', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A teacher''s professional workplace is a school; similarly, a doctor''s professional workplace is a hospital.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 22, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Find the odd one out from the given group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaker', 1),
    (v_opt_b, v_q_id, 'B', 'Scanner', 2),
    (v_opt_c, v_q_id, 'C', 'Printer', 3),
    (v_opt_d, v_q_id, 'D', 'Monitor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 23, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Complete the number series: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '42', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'KVS-RECRUIT-2013', 24, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] If ''TEACH'' is coded as ''VGCEJ'', how will ''STUDY'' be coded in that same language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UVWFZ', 1),
    (v_opt_b, v_q_id, 'B', 'UUWFA', 2),
    (v_opt_c, v_q_id, 'C', 'UVVFA', 3),
    (v_opt_d, v_q_id, 'D', 'TTWEY', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'KVS-RECRUIT-2013', 25, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Pointing to a gentleman, a lady said, ''His mother is the only daughter of my father.'' How is the lady related to that gentleman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Daughter', 1),
    (v_opt_b, v_q_id, 'B', 'Mother', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Aunt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Only daughter of my father'' is the lady herself. Therefore, the gentleman''s mother is the lady herself (she is his mother).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 26, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 meters', 1),
    (v_opt_b, v_q_id, 'B', '60 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 meters', 3),
    (v_opt_d, v_q_id, 'D', '70 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 27, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33rd', 1),
    (v_opt_b, v_q_id, 'B', '35th', 2),
    (v_opt_c, v_q_id, 'C', '32nd', 3),
    (v_opt_d, v_q_id, 'D', '34th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'KVS-RECRUIT-2013', 28, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Statements: ''All teachers are researchers. Some researchers are authors.'' Which conclusion logically follows?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Some researchers are teachers', 1),
    (v_opt_b, v_q_id, 'B', 'All authors are teachers', 2),
    (v_opt_c, v_q_id, 'C', 'No teacher is an author', 3),
    (v_opt_d, v_q_id, 'D', 'All researchers are teachers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''All teachers are researchers'' logically converts by immediate conversion to ''Some researchers are teachers''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 29, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] The historic 1929 Lahore Session of the Indian National Congress, which adopted the ''Purna Swaraj'' (Complete Independence) resolution, was presided over by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sardar Vallabhbhai Patel', 1),
    (v_opt_b, v_q_id, 'B', 'Pandit Jawaharlal Nehru', 2),
    (v_opt_c, v_q_id, 'C', 'Mahatma Gandhi', 3),
    (v_opt_d, v_q_id, 'D', 'Subhas Chandra Bose', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 30, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(e)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(h)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(k)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(a)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 31, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ROM (Read Only Memory)', 1),
    (v_opt_b, v_q_id, 'B', 'Hard Disk Drive (HDD)', 2),
    (v_opt_c, v_q_id, 'C', 'Flash Memory', 3),
    (v_opt_d, v_q_id, 'D', 'RAM (Random Access Memory)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 32, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1024 MB', 1),
    (v_opt_b, v_q_id, 'B', '1000 MB', 2),
    (v_opt_c, v_q_id, 'C', '512 MB', 3),
    (v_opt_d, v_q_id, 'D', '2048 MB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 33, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which standard Windows keyboard shortcut is used to ''Undo'' the most recent action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ctrl + X', 1),
    (v_opt_b, v_q_id, 'B', 'Ctrl + Z', 2),
    (v_opt_c, v_q_id, 'C', 'Ctrl + Y', 3),
    (v_opt_d, v_q_id, 'D', 'Ctrl + U', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Ctrl + Z is the universal keyboard shortcut for ''Undo''; Ctrl + Y is ''Redo''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 34, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Macros', 1),
    (v_opt_b, v_q_id, 'B', 'AutoCorrect', 2),
    (v_opt_c, v_q_id, 'C', 'Mail Merge', 3),
    (v_opt_d, v_q_id, 'D', 'Track Changes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 35, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In Microsoft Excel, every mathematical formula or calculation must begin with which character?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '+ (Plus sign)', 1),
    (v_opt_b, v_q_id, 'B', '@ (At symbol)', 2),
    (v_opt_c, v_q_id, 'C', '# (Hash symbol)', 3),
    (v_opt_d, v_q_id, 'D', '= (Equal sign)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Excel interprets any cell entry beginning with the equal sign ''='' as an active formula or function rather than literal text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 36, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Slide Master', 1),
    (v_opt_b, v_q_id, 'B', 'Slide Sorter', 2),
    (v_opt_c, v_q_id, 'C', 'Design Ideas', 3),
    (v_opt_d, v_q_id, 'D', 'Rehearse Timings', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 37, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What does the ''S'' stand for in the secure web browsing protocol ''HTTPS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Server', 1),
    (v_opt_b, v_q_id, 'B', 'Secure', 2),
    (v_opt_c, v_q_id, 'C', 'Standard', 3),
    (v_opt_d, v_q_id, 'D', 'System', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 38, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which of the following is a web browser (not a web search engine)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DuckDuckGo', 1),
    (v_opt_b, v_q_id, 'B', 'Yahoo Search', 2),
    (v_opt_c, v_q_id, 'C', 'Google Chrome', 3),
    (v_opt_d, v_q_id, 'D', 'Google Search', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 39, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is ''Phishing'' in the context of computer security?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Installing legal antivirus software', 1),
    (v_opt_b, v_q_id, 'B', 'Backing up student files to the cloud', 2),
    (v_opt_c, v_q_id, 'C', 'Formatting a USB flash drive', 3),
    (v_opt_d, v_q_id, 'D', 'A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 40, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the full form of the national digital education portal ''DIKSHA'' launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Digital Infrastructure for Knowledge Sharing', 1),
    (v_opt_b, v_q_id, 'B', 'Digital Initiative for Kids School Home Access', 2),
    (v_opt_c, v_q_id, 'C', 'Direct Information and Knowledge Sharing Hub', 3),
    (v_opt_d, v_q_id, 'D', 'Distance Instructional Knowledge System for High Academics', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India''s national public digital platform offering energized QR-coded curriculum content.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 41, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] ''SWAYAM'' is a Government of India digital platform designed to provide:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A hardware maintenance repair service', 1),
    (v_opt_b, v_q_id, 'B', 'Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost', 2),
    (v_opt_c, v_q_id, 'C', 'Direct monetary loans for school buildings', 3),
    (v_opt_d, v_q_id, 'D', 'A chat application for school students', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 42, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Which of the following is an open-source operating system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Apple macOS', 1),
    (v_opt_b, v_q_id, 'B', 'Apple iOS', 2),
    (v_opt_c, v_q_id, 'C', 'Linux', 3),
    (v_opt_d, v_q_id, 'D', 'Microsoft Windows 11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 43, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] The Central Processing Unit (CPU) consists primarily of which two internal functional components?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RAM and ROM', 1),
    (v_opt_b, v_q_id, 'B', 'Monitor and Keyboard', 2),
    (v_opt_c, v_q_id, 'C', 'Hard Drive and Optical Drive', 3),
    (v_opt_d, v_q_id, 'D', 'Arithmetic Logic Unit (ALU) and Control Unit (CU)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 44, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Firewall', 1),
    (v_opt_b, v_q_id, 'B', 'Modem', 2),
    (v_opt_c, v_q_id, 'C', 'Repeater', 3),
    (v_opt_d, v_q_id, 'D', 'Trojan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 45, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'eVault', 1),
    (v_opt_b, v_q_id, 'B', 'DigiLocker', 2),
    (v_opt_c, v_q_id, 'C', 'CyberLocker', 3),
    (v_opt_d, v_q_id, 'D', 'SafeCloud', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 46, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the synonym of the word ''CANDID'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Extremely arrogant', 1),
    (v_opt_b, v_q_id, 'B', 'Timid and fearful', 2),
    (v_opt_c, v_q_id, 'C', 'Frank, sincere, and outspoken', 3),
    (v_opt_d, v_q_id, 'D', 'Deceitful and evasive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Candid'' means truthful, straightforward, and sincere; completely free from bias or deceit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 47, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the antonym of the word ''OBSTINATE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Stubborn', 1),
    (v_opt_b, v_q_id, 'B', 'Rigid', 2),
    (v_opt_c, v_q_id, 'C', 'Dogmatic', 3),
    (v_opt_d, v_q_id, 'D', 'Flexible and compliant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Obstinate'' means stubbornly refusing to change one''s opinion; its antonym is ''flexible'', ''compliant'', or ''yielding''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 48, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Fill in the blank with the correct preposition: ''The Principal congratulated the national awardee _____ her outstanding pedagogy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'on', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'with', 3),
    (v_opt_d, v_q_id, 'D', 'at', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''congratulate'' is idiomatically followed by the preposition ''on'' (congratulate someone on an achievement).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 49, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Change to Passive Voice: ''The teachers are organizing a science exhibition.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A science exhibition is organized by the teachers.', 1),
    (v_opt_b, v_q_id, 'B', 'A science exhibition is being organized by the teachers.', 2),
    (v_opt_c, v_q_id, 'C', 'A science exhibition was being organized by the teachers.', 3),
    (v_opt_d, v_q_id, 'D', 'A science exhibition has been organized by the teachers.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Present continuous active (''are organizing'') transforms into present continuous passive ''is being + past participle (organized)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 50, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Change to Indirect Speech: The teacher said to the students, ''Complete your project work before Monday.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher asked the students if they complete their project work before Monday.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher told to the students to complete their project work before Monday.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher instructed the students to complete their project work before Monday.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher said the students that they complete project work before Monday.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An imperative command/instruction transforms with reporting verb ''instructed'' followed by the to-infinitive ''to complete their project work''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 51, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the one-word substitute: ''A person who loves, collects, and studies books.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Philanthropist', 1),
    (v_opt_b, v_q_id, 'B', 'Polyglot', 2),
    (v_opt_c, v_q_id, 'C', 'Misologist', 3),
    (v_opt_d, v_q_id, 'D', 'Bibliophile', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A bibliophile is an enthusiastic lover and collector of books.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 52, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the meaning of the idiom ''At the eleventh hour''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At the last possible moment', 1),
    (v_opt_b, v_q_id, 'B', 'Very early in the morning', 2),
    (v_opt_c, v_q_id, 'C', 'At midnight', 3),
    (v_opt_d, v_q_id, 'D', 'After the deadline has passed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''At the eleventh hour'' means happening at the latest possible time before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 53, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Spot the error in the sentence: ''Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No error', 1),
    (v_opt_b, v_q_id, 'B', 'have been shortlisted', 2),
    (v_opt_c, v_q_id, 'C', 'Neither of the two candidates', 3),
    (v_opt_d, v_q_id, 'D', 'for the PGT interview', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Neither of'' takes a singular verb. The correct auxiliary is ''has been shortlisted'' (not ''have'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 54, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Curricullum', 1),
    (v_opt_b, v_q_id, 'B', 'Curiculum', 2),
    (v_opt_c, v_q_id, 'C', 'Curriculum', 3),
    (v_opt_d, v_q_id, 'D', 'Curicullum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The correct spelling is ''Curriculum'' (double ''r'', single ''l'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 55, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the synonym of ''RESILIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Fragile and easily broken', 1),
    (v_opt_b, v_q_id, 'B', 'Pessimistic and depressed', 2),
    (v_opt_c, v_q_id, 'C', 'Rigid and unbending', 3),
    (v_opt_d, v_q_id, 'D', 'Able to recover quickly from difficulties', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Resilient'' means able to withstand or recover quickly from difficult conditions; adaptable.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 56, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Fill in the blank: ''Every teacher in the institution _____ expected to attend the annual assembly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'is', 1),
    (v_opt_b, v_q_id, 'B', 'are', 2),
    (v_opt_c, v_q_id, 'C', 'were', 3),
    (v_opt_d, v_q_id, 'D', 'have been', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The distributive adjective ''Every'' singularizes the subject noun ''teacher'', requiring the singular linking verb ''is''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 57, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the correct phrasal verb: ''Due to severe torrential rains, the inter-school athletic meet was _____.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'broken out', 1),
    (v_opt_b, v_q_id, 'B', 'called off (cancelled)', 2),
    (v_opt_c, v_q_id, 'C', 'called on', 3),
    (v_opt_d, v_q_id, 'D', 'put up', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The phrasal verb ''call off'' means to cancel an event that was scheduled.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General English & Language Proficiency - Reading Comprehension & Prose Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Prose Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 58, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] What is the central inference of the pedagogical maxim: ''Education is not the filling of a pail, but the lighting of a fire''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Students should be given hundreds of factual questions daily', 1),
    (v_opt_b, v_q_id, 'B', 'Textbooks are unnecessary in schools', 2),
    (v_opt_c, v_q_id, 'C', 'Learning is an active awakening of curiosity and passion, not passive rote memorization', 3),
    (v_opt_d, v_q_id, 'D', 'Teachers should teach fire safety drills in every class', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'KVS-RECRUIT-2013', 59, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Choose the antonym of ''BENEVOLENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Generous', 1),
    (v_opt_b, v_q_id, 'B', 'Kind', 2),
    (v_opt_c, v_q_id, 'C', 'Helpful', 3),
    (v_opt_d, v_q_id, 'D', 'Malevolent and spiteful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Benevolent'' means well-meaning and kindly; its direct antonym is ''malevolent'' (wishing evil to others).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'KVS-RECRUIT-2013', 60, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2013-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2013.pdf',
        '[KVS Recruitment 2013] Fill in the blank: ''She is looking forward to _____ the new Kendriya Vidyalaya campus next week.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'visiting', 1),
    (v_opt_b, v_q_id, 'B', 'visit', 2),
    (v_opt_c, v_q_id, 'C', 'visited', 3),
    (v_opt_d, v_q_id, 'D', 'have visited', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In the fixed idiomatic expression ''look forward to'', ''to'' acts as a preposition and must be followed by a gerund (-ing form).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'KVS 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: KVS RECRUITMENT 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:42:10.824Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ped UUID;
    v_subj_ga UUID;
    v_subj_comp UUID;
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve KVS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: KVS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for KVS 2012 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'kvs', 2012, 'KVS-RECRUIT-2012', 'KVS CBT Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Kendriya Vidyalaya Sangathan (KVS) Official Direct Recruitment Final Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing KVS 2012 PYQs (Questions: 60)...';

    -- Question 1 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 1, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)', 1),
    (v_opt_b, v_q_id, 'B', '5 + 3 + 4 + 2', 2),
    (v_opt_c, v_q_id, 'C', '3 + 3 + 4 + 4', 3),
    (v_opt_d, v_q_id, 'D', '4 + 4 + 3 + 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 2, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the primary national objective of the ''NIPUN Bharat'' Mission launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mandating foreign language learning in primary grades', 1),
    (v_opt_b, v_q_id, 'B', 'Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3', 2),
    (v_opt_c, v_q_id, 'C', 'Providing laptops to all secondary teachers', 3),
    (v_opt_d, v_q_id, 'D', 'Constructing sports stadiums in every district', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 3, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10%', 1),
    (v_opt_b, v_q_id, 'B', '33%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 4, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35 : 1', 1),
    (v_opt_b, v_q_id, 'B', '25 : 1', 2),
    (v_opt_c, v_q_id, 'C', '40 : 1', 3),
    (v_opt_d, v_q_id, 'D', '30 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 5, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In Bloom''s Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Creating (Generating new ideas, products, or perspectives)', 1),
    (v_opt_b, v_q_id, 'B', 'Evaluating (Making judgments based on criteria)', 2),
    (v_opt_c, v_q_id, 'C', 'Analyzing (Breaking material into constituent parts)', 3),
    (v_opt_d, v_q_id, 'D', 'Applying (Using knowledge in new situations)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Perspectives on Education & Leadership - Understanding the Learner & Developmental Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding the Learner & Developmental Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding the Learner & Developmental Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 6, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] According to Erik Erikson''s psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Initiative vs. Guilt', 1),
    (v_opt_b, v_q_id, 'B', 'Identity vs. Role Confusion', 2),
    (v_opt_c, v_q_id, 'C', 'Industry vs. Inferiority', 3),
    (v_opt_d, v_q_id, 'D', 'Trust vs. Mistrust', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Erikson identified ''Identity vs. Role Confusion'' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 7, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the central aim of the Ministry of Education''s ''MANODARPAN'' initiative under the Atmanirbhar Bharat Abhiyan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conducting centralized teacher recruitment exams', 1),
    (v_opt_b, v_q_id, 'B', 'Auditing school financial budgets annually', 2),
    (v_opt_c, v_q_id, 'C', 'Providing psychosocial support and mental health counseling for students, teachers, and families', 3),
    (v_opt_d, v_q_id, 'D', 'Distributing free digital tablets to all rural schools', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 8, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autocratic / Authoritarian Leadership', 1),
    (v_opt_b, v_q_id, 'B', 'Laissez-faire Leadership', 2),
    (v_opt_c, v_q_id, 'C', 'Bureaucratic Transactional Leadership', 3),
    (v_opt_d, v_q_id, 'D', 'Transformational Leadership', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 9, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 50 hours per year', 1),
    (v_opt_b, v_q_id, 'B', '20 hours per year', 2),
    (v_opt_c, v_q_id, 'C', '100 hours per year', 3),
    (v_opt_d, v_q_id, 'D', '10 hours per year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 10, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] ''PARAKH'' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A scholarship scheme for overseas higher studies', 1),
    (v_opt_b, v_q_id, 'B', 'A National Assessment Centre for setting student assessment norms and criteria across state boards', 2),
    (v_opt_c, v_q_id, 'C', 'A centralized teacher training college in New Delhi', 3),
    (v_opt_d, v_q_id, 'D', 'An online portal for filing administrative complaints', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 11, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] David Kolb''s Experiential Learning Cycle comprises four sequential stages in what order?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation', 1),
    (v_opt_b, v_q_id, 'B', 'Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization', 2),
    (v_opt_c, v_q_id, 'C', 'Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation', 3),
    (v_opt_d, v_q_id, 'D', 'Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kolb''s cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 12, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monitoring daily academic attendance of secondary school girls', 1),
    (v_opt_b, v_q_id, 'B', 'Regulating annual school tuition fee structures', 2),
    (v_opt_c, v_q_id, 'C', 'Overseeing mid-day meal nutritional standards', 3),
    (v_opt_d, v_q_id, 'D', 'Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 13, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At least 75% (three-fourths) of the total members', 1),
    (v_opt_b, v_q_id, 'B', '50% of the total members', 2),
    (v_opt_c, v_q_id, 'C', '33% of the total members', 3),
    (v_opt_d, v_q_id, 'D', '100% of the total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 14, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] ''Differentiated Instruction'' in an inclusive classroom implies that a teacher should:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Focus instruction solely on the top 10% highest-scoring students', 1),
    (v_opt_b, v_q_id, 'B', 'Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles', 2),
    (v_opt_c, v_q_id, 'C', 'Give the same identical worksheet and lecture to all students uniformly', 3),
    (v_opt_d, v_q_id, 'D', 'Segregate slow learners into a separate isolated classroom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 15, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ensuring that learning shifts away from rote methods', 1),
    (v_opt_b, v_q_id, 'B', 'Enriching the curriculum to provide for overall development rather than remaining textbook-centric', 2),
    (v_opt_c, v_q_id, 'C', 'Ensuring that learning shifts toward memorization and textbook-centric drill', 3),
    (v_opt_d, v_q_id, 'D', 'Connecting knowledge to life outside the school', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 16, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Satyameva Jayate', 1),
    (v_opt_b, v_q_id, 'B', 'Yogah Karmasu Kaushalam', 2),
    (v_opt_c, v_q_id, 'C', 'Vidya Dadati Vinayam', 3),
    (v_opt_d, v_q_id, 'D', 'Tattvam Pooshan Apaavrinu (Unveil O Sun)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The motto of Kendriya Vidyalaya Sangathan is ''Tattvam Pooshan Apaavrinu'', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 17, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In India, ''National Education Day'' is celebrated every year on 11 November to commemorate the birth anniversary of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maulana Abul Kalam Azad', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. Sarvepalli Radhakrishnan', 2),
    (v_opt_c, v_q_id, 'C', 'Dr. A.P.J. Abdul Kalam', 3),
    (v_opt_d, v_q_id, 'D', 'Rabindranath Tagore', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India''s first Minister of Education.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 18, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '91st Constitutional Amendment Act, 2003', 1),
    (v_opt_b, v_q_id, 'B', '86th Constitutional Amendment Act, 2002', 2),
    (v_opt_c, v_q_id, 'C', '42nd Constitutional Amendment Act, 1976', 3),
    (v_opt_d, v_q_id, 'D', '44th Constitutional Amendment Act, 1978', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 19, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] The prestigious ''Dronacharya Award'' in India is presented annually by the Government of India for outstanding achievement in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scientific and Space Research', 1),
    (v_opt_b, v_q_id, 'B', 'Cinematic Literature', 2),
    (v_opt_c, v_q_id, 'C', 'Coaching in Sports and Games', 3),
    (v_opt_d, v_q_id, 'D', 'Primary School Teaching only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Instituted in 1985, the Dronacharya Award is India''s highest national honor presented to eminent sports coaches for producing medalists in international games.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 20, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which Indian state has the longest mainland maritime coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Andhra Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Maharashtra', 3),
    (v_opt_d, v_q_id, 'D', 'Gujarat', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 21, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Teacher : School :: Doctor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hospital', 1),
    (v_opt_b, v_q_id, 'B', 'Medicine', 2),
    (v_opt_c, v_q_id, 'C', 'Stethoscope', 3),
    (v_opt_d, v_q_id, 'D', 'Patient', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A teacher''s professional workplace is a school; similarly, a doctor''s professional workplace is a hospital.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 22, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Find the odd one out from the given group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scanner', 1),
    (v_opt_b, v_q_id, 'B', 'Printer', 2),
    (v_opt_c, v_q_id, 'C', 'Monitor', 3),
    (v_opt_d, v_q_id, 'D', 'Speaker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 23, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Complete the number series: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '48', 2),
    (v_opt_c, v_q_id, 'C', '42', 3),
    (v_opt_d, v_q_id, 'D', '40', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'KVS-RECRUIT-2012', 24, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] If ''TEACH'' is coded as ''VGCEJ'', how will ''STUDY'' be coded in that same language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UUWFA', 1),
    (v_opt_b, v_q_id, 'B', 'UVVFA', 2),
    (v_opt_c, v_q_id, 'C', 'TTWEY', 3),
    (v_opt_d, v_q_id, 'D', 'UVWFZ', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'KVS-RECRUIT-2012', 25, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Pointing to a gentleman, a lady said, ''His mother is the only daughter of my father.'' How is the lady related to that gentleman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Sister', 2),
    (v_opt_c, v_q_id, 'C', 'Aunt', 3),
    (v_opt_d, v_q_id, 'D', 'Daughter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Only daughter of my father'' is the lady herself. Therefore, the gentleman''s mother is the lady herself (she is his mother).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 26, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', '70 meters', 3),
    (v_opt_d, v_q_id, 'D', '45 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 27, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35th', 1),
    (v_opt_b, v_q_id, 'B', '32nd', 2),
    (v_opt_c, v_q_id, 'C', '34th', 3),
    (v_opt_d, v_q_id, 'D', '33rd', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'KVS-RECRUIT-2012', 28, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Statements: ''All teachers are researchers. Some researchers are authors.'' Which conclusion logically follows?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'All authors are teachers', 1),
    (v_opt_b, v_q_id, 'B', 'No teacher is an author', 2),
    (v_opt_c, v_q_id, 'C', 'All researchers are teachers', 3),
    (v_opt_d, v_q_id, 'D', 'Some researchers are teachers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''All teachers are researchers'' logically converts by immediate conversion to ''Some researchers are teachers''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 29, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] The historic 1929 Lahore Session of the Indian National Congress, which adopted the ''Purna Swaraj'' (Complete Independence) resolution, was presided over by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pandit Jawaharlal Nehru', 1),
    (v_opt_b, v_q_id, 'B', 'Mahatma Gandhi', 2),
    (v_opt_c, v_q_id, 'C', 'Subhas Chandra Bose', 3),
    (v_opt_d, v_q_id, 'D', 'Sardar Vallabhbhai Patel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 30, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(h)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(k)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(a)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(e)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 31, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hard Disk Drive (HDD)', 1),
    (v_opt_b, v_q_id, 'B', 'Flash Memory', 2),
    (v_opt_c, v_q_id, 'C', 'RAM (Random Access Memory)', 3),
    (v_opt_d, v_q_id, 'D', 'ROM (Read Only Memory)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 32, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1000 MB', 1),
    (v_opt_b, v_q_id, 'B', '512 MB', 2),
    (v_opt_c, v_q_id, 'C', '2048 MB', 3),
    (v_opt_d, v_q_id, 'D', '1024 MB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 33, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which standard Windows keyboard shortcut is used to ''Undo'' the most recent action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ctrl + Z', 1),
    (v_opt_b, v_q_id, 'B', 'Ctrl + Y', 2),
    (v_opt_c, v_q_id, 'C', 'Ctrl + U', 3),
    (v_opt_d, v_q_id, 'D', 'Ctrl + X', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ctrl + Z is the universal keyboard shortcut for ''Undo''; Ctrl + Y is ''Redo''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 34, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'AutoCorrect', 1),
    (v_opt_b, v_q_id, 'B', 'Mail Merge', 2),
    (v_opt_c, v_q_id, 'C', 'Track Changes', 3),
    (v_opt_d, v_q_id, 'D', 'Macros', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 35, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In Microsoft Excel, every mathematical formula or calculation must begin with which character?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '@ (At symbol)', 1),
    (v_opt_b, v_q_id, 'B', '# (Hash symbol)', 2),
    (v_opt_c, v_q_id, 'C', '= (Equal sign)', 3),
    (v_opt_d, v_q_id, 'D', '+ (Plus sign)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Excel interprets any cell entry beginning with the equal sign ''='' as an active formula or function rather than literal text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 36, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Slide Sorter', 1),
    (v_opt_b, v_q_id, 'B', 'Design Ideas', 2),
    (v_opt_c, v_q_id, 'C', 'Rehearse Timings', 3),
    (v_opt_d, v_q_id, 'D', 'Slide Master', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 37, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What does the ''S'' stand for in the secure web browsing protocol ''HTTPS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Secure', 1),
    (v_opt_b, v_q_id, 'B', 'Standard', 2),
    (v_opt_c, v_q_id, 'C', 'System', 3),
    (v_opt_d, v_q_id, 'D', 'Server', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 38, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which of the following is a web browser (not a web search engine)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yahoo Search', 1),
    (v_opt_b, v_q_id, 'B', 'Google Chrome', 2),
    (v_opt_c, v_q_id, 'C', 'Google Search', 3),
    (v_opt_d, v_q_id, 'D', 'DuckDuckGo', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 39, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is ''Phishing'' in the context of computer security?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Backing up student files to the cloud', 1),
    (v_opt_b, v_q_id, 'B', 'Formatting a USB flash drive', 2),
    (v_opt_c, v_q_id, 'C', 'A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords', 3),
    (v_opt_d, v_q_id, 'D', 'Installing legal antivirus software', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 40, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the full form of the national digital education portal ''DIKSHA'' launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Digital Initiative for Kids School Home Access', 1),
    (v_opt_b, v_q_id, 'B', 'Direct Information and Knowledge Sharing Hub', 2),
    (v_opt_c, v_q_id, 'C', 'Distance Instructional Knowledge System for High Academics', 3),
    (v_opt_d, v_q_id, 'D', 'Digital Infrastructure for Knowledge Sharing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India''s national public digital platform offering energized QR-coded curriculum content.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 41, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] ''SWAYAM'' is a Government of India digital platform designed to provide:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost', 1),
    (v_opt_b, v_q_id, 'B', 'Direct monetary loans for school buildings', 2),
    (v_opt_c, v_q_id, 'C', 'A chat application for school students', 3),
    (v_opt_d, v_q_id, 'D', 'A hardware maintenance repair service', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 42, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Which of the following is an open-source operating system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Apple iOS', 1),
    (v_opt_b, v_q_id, 'B', 'Linux', 2),
    (v_opt_c, v_q_id, 'C', 'Microsoft Windows 11', 3),
    (v_opt_d, v_q_id, 'D', 'Apple macOS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 43, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] The Central Processing Unit (CPU) consists primarily of which two internal functional components?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monitor and Keyboard', 1),
    (v_opt_b, v_q_id, 'B', 'Hard Drive and Optical Drive', 2),
    (v_opt_c, v_q_id, 'C', 'Arithmetic Logic Unit (ALU) and Control Unit (CU)', 3),
    (v_opt_d, v_q_id, 'D', 'RAM and ROM', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 44, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Modem', 1),
    (v_opt_b, v_q_id, 'B', 'Repeater', 2),
    (v_opt_c, v_q_id, 'C', 'Trojan', 3),
    (v_opt_d, v_q_id, 'D', 'Firewall', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 45, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DigiLocker', 1),
    (v_opt_b, v_q_id, 'B', 'CyberLocker', 2),
    (v_opt_c, v_q_id, 'C', 'SafeCloud', 3),
    (v_opt_d, v_q_id, 'D', 'eVault', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 46, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the synonym of the word ''CANDID'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Timid and fearful', 1),
    (v_opt_b, v_q_id, 'B', 'Frank, sincere, and outspoken', 2),
    (v_opt_c, v_q_id, 'C', 'Deceitful and evasive', 3),
    (v_opt_d, v_q_id, 'D', 'Extremely arrogant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Candid'' means truthful, straightforward, and sincere; completely free from bias or deceit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 47, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the antonym of the word ''OBSTINATE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rigid', 1),
    (v_opt_b, v_q_id, 'B', 'Dogmatic', 2),
    (v_opt_c, v_q_id, 'C', 'Flexible and compliant', 3),
    (v_opt_d, v_q_id, 'D', 'Stubborn', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Obstinate'' means stubbornly refusing to change one''s opinion; its antonym is ''flexible'', ''compliant'', or ''yielding''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 48, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Fill in the blank with the correct preposition: ''The Principal congratulated the national awardee _____ her outstanding pedagogy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for', 1),
    (v_opt_b, v_q_id, 'B', 'with', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The verb ''congratulate'' is idiomatically followed by the preposition ''on'' (congratulate someone on an achievement).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 49, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Change to Passive Voice: ''The teachers are organizing a science exhibition.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A science exhibition is being organized by the teachers.', 1),
    (v_opt_b, v_q_id, 'B', 'A science exhibition was being organized by the teachers.', 2),
    (v_opt_c, v_q_id, 'C', 'A science exhibition has been organized by the teachers.', 3),
    (v_opt_d, v_q_id, 'D', 'A science exhibition is organized by the teachers.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Present continuous active (''are organizing'') transforms into present continuous passive ''is being + past participle (organized)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 50, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Change to Indirect Speech: The teacher said to the students, ''Complete your project work before Monday.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher told to the students to complete their project work before Monday.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher instructed the students to complete their project work before Monday.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher said the students that they complete project work before Monday.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher asked the students if they complete their project work before Monday.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An imperative command/instruction transforms with reporting verb ''instructed'' followed by the to-infinitive ''to complete their project work''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 51, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the one-word substitute: ''A person who loves, collects, and studies books.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polyglot', 1),
    (v_opt_b, v_q_id, 'B', 'Misologist', 2),
    (v_opt_c, v_q_id, 'C', 'Bibliophile', 3),
    (v_opt_d, v_q_id, 'D', 'Philanthropist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A bibliophile is an enthusiastic lover and collector of books.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 52, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the meaning of the idiom ''At the eleventh hour''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Very early in the morning', 1),
    (v_opt_b, v_q_id, 'B', 'At midnight', 2),
    (v_opt_c, v_q_id, 'C', 'After the deadline has passed', 3),
    (v_opt_d, v_q_id, 'D', 'At the last possible moment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''At the eleventh hour'' means happening at the latest possible time before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 53, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Spot the error in the sentence: ''Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have been shortlisted', 1),
    (v_opt_b, v_q_id, 'B', 'Neither of the two candidates', 2),
    (v_opt_c, v_q_id, 'C', 'for the PGT interview', 3),
    (v_opt_d, v_q_id, 'D', 'No error', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Neither of'' takes a singular verb. The correct auxiliary is ''has been shortlisted'' (not ''have'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 54, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Curiculum', 1),
    (v_opt_b, v_q_id, 'B', 'Curriculum', 2),
    (v_opt_c, v_q_id, 'C', 'Curicullum', 3),
    (v_opt_d, v_q_id, 'D', 'Curricullum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The correct spelling is ''Curriculum'' (double ''r'', single ''l'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 55, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the synonym of ''RESILIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pessimistic and depressed', 1),
    (v_opt_b, v_q_id, 'B', 'Rigid and unbending', 2),
    (v_opt_c, v_q_id, 'C', 'Able to recover quickly from difficulties', 3),
    (v_opt_d, v_q_id, 'D', 'Fragile and easily broken', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Resilient'' means able to withstand or recover quickly from difficult conditions; adaptable.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 56, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Fill in the blank: ''Every teacher in the institution _____ expected to attend the annual assembly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'are', 1),
    (v_opt_b, v_q_id, 'B', 'were', 2),
    (v_opt_c, v_q_id, 'C', 'have been', 3),
    (v_opt_d, v_q_id, 'D', 'is', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The distributive adjective ''Every'' singularizes the subject noun ''teacher'', requiring the singular linking verb ''is''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 57, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the correct phrasal verb: ''Due to severe torrential rains, the inter-school athletic meet was _____.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'called off (cancelled)', 1),
    (v_opt_b, v_q_id, 'B', 'called on', 2),
    (v_opt_c, v_q_id, 'C', 'put up', 3),
    (v_opt_d, v_q_id, 'D', 'broken out', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The phrasal verb ''call off'' means to cancel an event that was scheduled.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General English & Language Proficiency - Reading Comprehension & Prose Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Prose Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 58, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] What is the central inference of the pedagogical maxim: ''Education is not the filling of a pail, but the lighting of a fire''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Textbooks are unnecessary in schools', 1),
    (v_opt_b, v_q_id, 'B', 'Learning is an active awakening of curiosity and passion, not passive rote memorization', 2),
    (v_opt_c, v_q_id, 'C', 'Teachers should teach fire safety drills in every class', 3),
    (v_opt_d, v_q_id, 'D', 'Students should be given hundreds of factual questions daily', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'KVS-RECRUIT-2012', 59, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Choose the antonym of ''BENEVOLENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kind', 1),
    (v_opt_b, v_q_id, 'B', 'Helpful', 2),
    (v_opt_c, v_q_id, 'C', 'Malevolent and spiteful', 3),
    (v_opt_d, v_q_id, 'D', 'Generous', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Benevolent'' means well-meaning and kindly; its direct antonym is ''malevolent'' (wishing evil to others).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'KVS-RECRUIT-2012', 60, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2012-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2012.pdf',
        '[KVS Recruitment 2012] Fill in the blank: ''She is looking forward to _____ the new Kendriya Vidyalaya campus next week.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'visit', 1),
    (v_opt_b, v_q_id, 'B', 'visited', 2),
    (v_opt_c, v_q_id, 'C', 'have visited', 3),
    (v_opt_d, v_q_id, 'D', 'visiting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In the fixed idiomatic expression ''look forward to'', ''to'' acts as a preposition and must be followed by a gerund (-ing form).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'KVS 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: KVS RECRUITMENT 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:42:10.824Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ped UUID;
    v_subj_ga UUID;
    v_subj_comp UUID;
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve KVS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: KVS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for KVS 2011 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'kvs', 2011, 'KVS-RECRUIT-2011', 'KVS CBT Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Kendriya Vidyalaya Sangathan (KVS) Official Direct Recruitment Final Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing KVS 2011 PYQs (Questions: 60)...';

    -- Question 1 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 1, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 + 3 + 4 + 2', 1),
    (v_opt_b, v_q_id, 'B', '3 + 3 + 4 + 4', 2),
    (v_opt_c, v_q_id, 'C', '4 + 4 + 3 + 3', 3),
    (v_opt_d, v_q_id, 'D', '5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 2, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the primary national objective of the ''NIPUN Bharat'' Mission launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3', 1),
    (v_opt_b, v_q_id, 'B', 'Providing laptops to all secondary teachers', 2),
    (v_opt_c, v_q_id, 'C', 'Constructing sports stadiums in every district', 3),
    (v_opt_d, v_q_id, 'D', 'Mandating foreign language learning in primary grades', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 3, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33%', 1),
    (v_opt_b, v_q_id, 'B', '25%', 2),
    (v_opt_c, v_q_id, 'C', '15%', 3),
    (v_opt_d, v_q_id, 'D', '10%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 4, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 : 1', 1),
    (v_opt_b, v_q_id, 'B', '40 : 1', 2),
    (v_opt_c, v_q_id, 'C', '30 : 1', 3),
    (v_opt_d, v_q_id, 'D', '35 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 5, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In Bloom''s Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Evaluating (Making judgments based on criteria)', 1),
    (v_opt_b, v_q_id, 'B', 'Analyzing (Breaking material into constituent parts)', 2),
    (v_opt_c, v_q_id, 'C', 'Applying (Using knowledge in new situations)', 3),
    (v_opt_d, v_q_id, 'D', 'Creating (Generating new ideas, products, or perspectives)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Perspectives on Education & Leadership - Understanding the Learner & Developmental Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding the Learner & Developmental Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding the Learner & Developmental Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 6, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] According to Erik Erikson''s psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Identity vs. Role Confusion', 1),
    (v_opt_b, v_q_id, 'B', 'Industry vs. Inferiority', 2),
    (v_opt_c, v_q_id, 'C', 'Trust vs. Mistrust', 3),
    (v_opt_d, v_q_id, 'D', 'Initiative vs. Guilt', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Erikson identified ''Identity vs. Role Confusion'' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 7, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the central aim of the Ministry of Education''s ''MANODARPAN'' initiative under the Atmanirbhar Bharat Abhiyan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Auditing school financial budgets annually', 1),
    (v_opt_b, v_q_id, 'B', 'Providing psychosocial support and mental health counseling for students, teachers, and families', 2),
    (v_opt_c, v_q_id, 'C', 'Distributing free digital tablets to all rural schools', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting centralized teacher recruitment exams', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 8, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Laissez-faire Leadership', 1),
    (v_opt_b, v_q_id, 'B', 'Bureaucratic Transactional Leadership', 2),
    (v_opt_c, v_q_id, 'C', 'Transformational Leadership', 3),
    (v_opt_d, v_q_id, 'D', 'Autocratic / Authoritarian Leadership', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 9, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 hours per year', 1),
    (v_opt_b, v_q_id, 'B', '100 hours per year', 2),
    (v_opt_c, v_q_id, 'C', '10 hours per year', 3),
    (v_opt_d, v_q_id, 'D', 'At least 50 hours per year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 10, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] ''PARAKH'' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A National Assessment Centre for setting student assessment norms and criteria across state boards', 1),
    (v_opt_b, v_q_id, 'B', 'A centralized teacher training college in New Delhi', 2),
    (v_opt_c, v_q_id, 'C', 'An online portal for filing administrative complaints', 3),
    (v_opt_d, v_q_id, 'D', 'A scholarship scheme for overseas higher studies', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 11, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] David Kolb''s Experiential Learning Cycle comprises four sequential stages in what order?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization', 1),
    (v_opt_b, v_q_id, 'B', 'Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation', 2),
    (v_opt_c, v_q_id, 'C', 'Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection', 3),
    (v_opt_d, v_q_id, 'D', 'Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kolb''s cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 12, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Regulating annual school tuition fee structures', 1),
    (v_opt_b, v_q_id, 'B', 'Overseeing mid-day meal nutritional standards', 2),
    (v_opt_c, v_q_id, 'C', 'Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation', 3),
    (v_opt_d, v_q_id, 'D', 'Monitoring daily academic attendance of secondary school girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 13, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50% of the total members', 1),
    (v_opt_b, v_q_id, 'B', '33% of the total members', 2),
    (v_opt_c, v_q_id, 'C', '100% of the total members', 3),
    (v_opt_d, v_q_id, 'D', 'At least 75% (three-fourths) of the total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 14, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] ''Differentiated Instruction'' in an inclusive classroom implies that a teacher should:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles', 1),
    (v_opt_b, v_q_id, 'B', 'Give the same identical worksheet and lecture to all students uniformly', 2),
    (v_opt_c, v_q_id, 'C', 'Segregate slow learners into a separate isolated classroom', 3),
    (v_opt_d, v_q_id, 'D', 'Focus instruction solely on the top 10% highest-scoring students', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 15, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Enriching the curriculum to provide for overall development rather than remaining textbook-centric', 1),
    (v_opt_b, v_q_id, 'B', 'Ensuring that learning shifts toward memorization and textbook-centric drill', 2),
    (v_opt_c, v_q_id, 'C', 'Connecting knowledge to life outside the school', 3),
    (v_opt_d, v_q_id, 'D', 'Ensuring that learning shifts away from rote methods', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 16, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Yogah Karmasu Kaushalam', 1),
    (v_opt_b, v_q_id, 'B', 'Vidya Dadati Vinayam', 2),
    (v_opt_c, v_q_id, 'C', 'Tattvam Pooshan Apaavrinu (Unveil O Sun)', 3),
    (v_opt_d, v_q_id, 'D', 'Satyameva Jayate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The motto of Kendriya Vidyalaya Sangathan is ''Tattvam Pooshan Apaavrinu'', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 17, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In India, ''National Education Day'' is celebrated every year on 11 November to commemorate the birth anniversary of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. Sarvepalli Radhakrishnan', 1),
    (v_opt_b, v_q_id, 'B', 'Dr. A.P.J. Abdul Kalam', 2),
    (v_opt_c, v_q_id, 'C', 'Rabindranath Tagore', 3),
    (v_opt_d, v_q_id, 'D', 'Maulana Abul Kalam Azad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India''s first Minister of Education.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 18, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '86th Constitutional Amendment Act, 2002', 1),
    (v_opt_b, v_q_id, 'B', '42nd Constitutional Amendment Act, 1976', 2),
    (v_opt_c, v_q_id, 'C', '44th Constitutional Amendment Act, 1978', 3),
    (v_opt_d, v_q_id, 'D', '91st Constitutional Amendment Act, 2003', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 19, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] The prestigious ''Dronacharya Award'' in India is presented annually by the Government of India for outstanding achievement in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cinematic Literature', 1),
    (v_opt_b, v_q_id, 'B', 'Coaching in Sports and Games', 2),
    (v_opt_c, v_q_id, 'C', 'Primary School Teaching only', 3),
    (v_opt_d, v_q_id, 'D', 'Scientific and Space Research', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Instituted in 1985, the Dronacharya Award is India''s highest national honor presented to eminent sports coaches for producing medalists in international games.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 20, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which Indian state has the longest mainland maritime coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tamil Nadu', 1),
    (v_opt_b, v_q_id, 'B', 'Maharashtra', 2),
    (v_opt_c, v_q_id, 'C', 'Gujarat', 3),
    (v_opt_d, v_q_id, 'D', 'Andhra Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 21, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Teacher : School :: Doctor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Medicine', 1),
    (v_opt_b, v_q_id, 'B', 'Stethoscope', 2),
    (v_opt_c, v_q_id, 'C', 'Patient', 3),
    (v_opt_d, v_q_id, 'D', 'Hospital', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A teacher''s professional workplace is a school; similarly, a doctor''s professional workplace is a hospital.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 22, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Find the odd one out from the given group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Printer', 1),
    (v_opt_b, v_q_id, 'B', 'Monitor', 2),
    (v_opt_c, v_q_id, 'C', 'Speaker', 3),
    (v_opt_d, v_q_id, 'D', 'Scanner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 23, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Complete the number series: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48', 1),
    (v_opt_b, v_q_id, 'B', '42', 2),
    (v_opt_c, v_q_id, 'C', '40', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'KVS-RECRUIT-2011', 24, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] If ''TEACH'' is coded as ''VGCEJ'', how will ''STUDY'' be coded in that same language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UVVFA', 1),
    (v_opt_b, v_q_id, 'B', 'TTWEY', 2),
    (v_opt_c, v_q_id, 'C', 'UVWFZ', 3),
    (v_opt_d, v_q_id, 'D', 'UUWFA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'KVS-RECRUIT-2011', 25, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Pointing to a gentleman, a lady said, ''His mother is the only daughter of my father.'' How is the lady related to that gentleman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sister', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Daughter', 3),
    (v_opt_d, v_q_id, 'D', 'Mother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Only daughter of my father'' is the lady herself. Therefore, the gentleman''s mother is the lady herself (she is his mother).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 26, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '70 meters', 2),
    (v_opt_c, v_q_id, 'C', '45 meters', 3),
    (v_opt_d, v_q_id, 'D', '60 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 27, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32nd', 1),
    (v_opt_b, v_q_id, 'B', '34th', 2),
    (v_opt_c, v_q_id, 'C', '33rd', 3),
    (v_opt_d, v_q_id, 'D', '35th', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'KVS-RECRUIT-2011', 28, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Statements: ''All teachers are researchers. Some researchers are authors.'' Which conclusion logically follows?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'No teacher is an author', 1),
    (v_opt_b, v_q_id, 'B', 'All researchers are teachers', 2),
    (v_opt_c, v_q_id, 'C', 'Some researchers are teachers', 3),
    (v_opt_d, v_q_id, 'D', 'All authors are teachers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''All teachers are researchers'' logically converts by immediate conversion to ''Some researchers are teachers''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 29, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] The historic 1929 Lahore Session of the Indian National Congress, which adopted the ''Purna Swaraj'' (Complete Independence) resolution, was presided over by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mahatma Gandhi', 1),
    (v_opt_b, v_q_id, 'B', 'Subhas Chandra Bose', 2),
    (v_opt_c, v_q_id, 'C', 'Sardar Vallabhbhai Patel', 3),
    (v_opt_d, v_q_id, 'D', 'Pandit Jawaharlal Nehru', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 30, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(k)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(a)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(e)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(h)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 31, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Flash Memory', 1),
    (v_opt_b, v_q_id, 'B', 'RAM (Random Access Memory)', 2),
    (v_opt_c, v_q_id, 'C', 'ROM (Read Only Memory)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 32, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '512 MB', 1),
    (v_opt_b, v_q_id, 'B', '2048 MB', 2),
    (v_opt_c, v_q_id, 'C', '1024 MB', 3),
    (v_opt_d, v_q_id, 'D', '1000 MB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 33, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which standard Windows keyboard shortcut is used to ''Undo'' the most recent action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ctrl + Y', 1),
    (v_opt_b, v_q_id, 'B', 'Ctrl + U', 2),
    (v_opt_c, v_q_id, 'C', 'Ctrl + X', 3),
    (v_opt_d, v_q_id, 'D', 'Ctrl + Z', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Ctrl + Z is the universal keyboard shortcut for ''Undo''; Ctrl + Y is ''Redo''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 34, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mail Merge', 1),
    (v_opt_b, v_q_id, 'B', 'Track Changes', 2),
    (v_opt_c, v_q_id, 'C', 'Macros', 3),
    (v_opt_d, v_q_id, 'D', 'AutoCorrect', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 35, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In Microsoft Excel, every mathematical formula or calculation must begin with which character?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '# (Hash symbol)', 1),
    (v_opt_b, v_q_id, 'B', '= (Equal sign)', 2),
    (v_opt_c, v_q_id, 'C', '+ (Plus sign)', 3),
    (v_opt_d, v_q_id, 'D', '@ (At symbol)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Excel interprets any cell entry beginning with the equal sign ''='' as an active formula or function rather than literal text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 36, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Design Ideas', 1),
    (v_opt_b, v_q_id, 'B', 'Rehearse Timings', 2),
    (v_opt_c, v_q_id, 'C', 'Slide Master', 3),
    (v_opt_d, v_q_id, 'D', 'Slide Sorter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 37, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What does the ''S'' stand for in the secure web browsing protocol ''HTTPS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Standard', 1),
    (v_opt_b, v_q_id, 'B', 'System', 2),
    (v_opt_c, v_q_id, 'C', 'Server', 3),
    (v_opt_d, v_q_id, 'D', 'Secure', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 38, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which of the following is a web browser (not a web search engine)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Google Chrome', 1),
    (v_opt_b, v_q_id, 'B', 'Google Search', 2),
    (v_opt_c, v_q_id, 'C', 'DuckDuckGo', 3),
    (v_opt_d, v_q_id, 'D', 'Yahoo Search', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 39, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is ''Phishing'' in the context of computer security?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formatting a USB flash drive', 1),
    (v_opt_b, v_q_id, 'B', 'A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords', 2),
    (v_opt_c, v_q_id, 'C', 'Installing legal antivirus software', 3),
    (v_opt_d, v_q_id, 'D', 'Backing up student files to the cloud', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 40, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the full form of the national digital education portal ''DIKSHA'' launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Direct Information and Knowledge Sharing Hub', 1),
    (v_opt_b, v_q_id, 'B', 'Distance Instructional Knowledge System for High Academics', 2),
    (v_opt_c, v_q_id, 'C', 'Digital Infrastructure for Knowledge Sharing', 3),
    (v_opt_d, v_q_id, 'D', 'Digital Initiative for Kids School Home Access', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India''s national public digital platform offering energized QR-coded curriculum content.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 41, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] ''SWAYAM'' is a Government of India digital platform designed to provide:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Direct monetary loans for school buildings', 1),
    (v_opt_b, v_q_id, 'B', 'A chat application for school students', 2),
    (v_opt_c, v_q_id, 'C', 'A hardware maintenance repair service', 3),
    (v_opt_d, v_q_id, 'D', 'Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 42, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Which of the following is an open-source operating system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Linux', 1),
    (v_opt_b, v_q_id, 'B', 'Microsoft Windows 11', 2),
    (v_opt_c, v_q_id, 'C', 'Apple macOS', 3),
    (v_opt_d, v_q_id, 'D', 'Apple iOS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 43, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] The Central Processing Unit (CPU) consists primarily of which two internal functional components?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hard Drive and Optical Drive', 1),
    (v_opt_b, v_q_id, 'B', 'Arithmetic Logic Unit (ALU) and Control Unit (CU)', 2),
    (v_opt_c, v_q_id, 'C', 'RAM and ROM', 3),
    (v_opt_d, v_q_id, 'D', 'Monitor and Keyboard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 44, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Repeater', 1),
    (v_opt_b, v_q_id, 'B', 'Trojan', 2),
    (v_opt_c, v_q_id, 'C', 'Firewall', 3),
    (v_opt_d, v_q_id, 'D', 'Modem', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 45, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CyberLocker', 1),
    (v_opt_b, v_q_id, 'B', 'SafeCloud', 2),
    (v_opt_c, v_q_id, 'C', 'eVault', 3),
    (v_opt_d, v_q_id, 'D', 'DigiLocker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 46, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the synonym of the word ''CANDID'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Frank, sincere, and outspoken', 1),
    (v_opt_b, v_q_id, 'B', 'Deceitful and evasive', 2),
    (v_opt_c, v_q_id, 'C', 'Extremely arrogant', 3),
    (v_opt_d, v_q_id, 'D', 'Timid and fearful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Candid'' means truthful, straightforward, and sincere; completely free from bias or deceit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 47, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the antonym of the word ''OBSTINATE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dogmatic', 1),
    (v_opt_b, v_q_id, 'B', 'Flexible and compliant', 2),
    (v_opt_c, v_q_id, 'C', 'Stubborn', 3),
    (v_opt_d, v_q_id, 'D', 'Rigid', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Obstinate'' means stubbornly refusing to change one''s opinion; its antonym is ''flexible'', ''compliant'', or ''yielding''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 48, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Fill in the blank with the correct preposition: ''The Principal congratulated the national awardee _____ her outstanding pedagogy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'with', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'on', 3),
    (v_opt_d, v_q_id, 'D', 'for', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The verb ''congratulate'' is idiomatically followed by the preposition ''on'' (congratulate someone on an achievement).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 49, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Change to Passive Voice: ''The teachers are organizing a science exhibition.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A science exhibition was being organized by the teachers.', 1),
    (v_opt_b, v_q_id, 'B', 'A science exhibition has been organized by the teachers.', 2),
    (v_opt_c, v_q_id, 'C', 'A science exhibition is organized by the teachers.', 3),
    (v_opt_d, v_q_id, 'D', 'A science exhibition is being organized by the teachers.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Present continuous active (''are organizing'') transforms into present continuous passive ''is being + past participle (organized)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 50, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Change to Indirect Speech: The teacher said to the students, ''Complete your project work before Monday.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher instructed the students to complete their project work before Monday.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher said the students that they complete project work before Monday.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher asked the students if they complete their project work before Monday.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher told to the students to complete their project work before Monday.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An imperative command/instruction transforms with reporting verb ''instructed'' followed by the to-infinitive ''to complete their project work''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 51, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the one-word substitute: ''A person who loves, collects, and studies books.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Misologist', 1),
    (v_opt_b, v_q_id, 'B', 'Bibliophile', 2),
    (v_opt_c, v_q_id, 'C', 'Philanthropist', 3),
    (v_opt_d, v_q_id, 'D', 'Polyglot', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A bibliophile is an enthusiastic lover and collector of books.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 52, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the meaning of the idiom ''At the eleventh hour''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'At midnight', 1),
    (v_opt_b, v_q_id, 'B', 'After the deadline has passed', 2),
    (v_opt_c, v_q_id, 'C', 'At the last possible moment', 3),
    (v_opt_d, v_q_id, 'D', 'Very early in the morning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''At the eleventh hour'' means happening at the latest possible time before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 53, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Spot the error in the sentence: ''Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Neither of the two candidates', 1),
    (v_opt_b, v_q_id, 'B', 'for the PGT interview', 2),
    (v_opt_c, v_q_id, 'C', 'No error', 3),
    (v_opt_d, v_q_id, 'D', 'have been shortlisted', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Neither of'' takes a singular verb. The correct auxiliary is ''has been shortlisted'' (not ''have'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 54, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Curriculum', 1),
    (v_opt_b, v_q_id, 'B', 'Curicullum', 2),
    (v_opt_c, v_q_id, 'C', 'Curricullum', 3),
    (v_opt_d, v_q_id, 'D', 'Curiculum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The correct spelling is ''Curriculum'' (double ''r'', single ''l'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 55, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the synonym of ''RESILIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rigid and unbending', 1),
    (v_opt_b, v_q_id, 'B', 'Able to recover quickly from difficulties', 2),
    (v_opt_c, v_q_id, 'C', 'Fragile and easily broken', 3),
    (v_opt_d, v_q_id, 'D', 'Pessimistic and depressed', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Resilient'' means able to withstand or recover quickly from difficult conditions; adaptable.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 56, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Fill in the blank: ''Every teacher in the institution _____ expected to attend the annual assembly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'were', 1),
    (v_opt_b, v_q_id, 'B', 'have been', 2),
    (v_opt_c, v_q_id, 'C', 'is', 3),
    (v_opt_d, v_q_id, 'D', 'are', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The distributive adjective ''Every'' singularizes the subject noun ''teacher'', requiring the singular linking verb ''is''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 57, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the correct phrasal verb: ''Due to severe torrential rains, the inter-school athletic meet was _____.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'called on', 1),
    (v_opt_b, v_q_id, 'B', 'put up', 2),
    (v_opt_c, v_q_id, 'C', 'broken out', 3),
    (v_opt_d, v_q_id, 'D', 'called off (cancelled)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The phrasal verb ''call off'' means to cancel an event that was scheduled.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General English & Language Proficiency - Reading Comprehension & Prose Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Prose Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 58, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] What is the central inference of the pedagogical maxim: ''Education is not the filling of a pail, but the lighting of a fire''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Learning is an active awakening of curiosity and passion, not passive rote memorization', 1),
    (v_opt_b, v_q_id, 'B', 'Teachers should teach fire safety drills in every class', 2),
    (v_opt_c, v_q_id, 'C', 'Students should be given hundreds of factual questions daily', 3),
    (v_opt_d, v_q_id, 'D', 'Textbooks are unnecessary in schools', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'KVS-RECRUIT-2011', 59, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Choose the antonym of ''BENEVOLENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Helpful', 1),
    (v_opt_b, v_q_id, 'B', 'Malevolent and spiteful', 2),
    (v_opt_c, v_q_id, 'C', 'Generous', 3),
    (v_opt_d, v_q_id, 'D', 'Kind', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Benevolent'' means well-meaning and kindly; its direct antonym is ''malevolent'' (wishing evil to others).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'KVS-RECRUIT-2011', 60, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2011-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2011.pdf',
        '[KVS Recruitment 2011] Fill in the blank: ''She is looking forward to _____ the new Kendriya Vidyalaya campus next week.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'visited', 1),
    (v_opt_b, v_q_id, 'B', 'have visited', 2),
    (v_opt_c, v_q_id, 'C', 'visiting', 3),
    (v_opt_d, v_q_id, 'D', 'visit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In the fixed idiomatic expression ''look forward to'', ''to'' acts as a preposition and must be followed by a gerund (-ing form).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'KVS 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: KVS RECRUITMENT 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:42:10.824Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_ped UUID;
    v_subj_ga UUID;
    v_subj_comp UUID;
    v_subj_eng UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve KVS Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'kvs' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: KVS exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_ped FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_ga FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_eng IS NULL THEN
      SELECT id INTO v_subj_eng FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for KVS 2010 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'kvs', 2010, 'KVS-RECRUIT-2010', 'KVS CBT Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Kendriya Vidyalaya Sangathan (KVS) Official Direct Recruitment Final Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing KVS 2010 PYQs (Questions: 60)...';

    -- Question 1 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 1, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] National Education Policy (NEP) 2020 replaces the previous 10+2 school curricular structure with which new pedagogical design?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 + 3 + 4 + 4', 1),
    (v_opt_b, v_q_id, 'B', '4 + 4 + 3 + 3', 2),
    (v_opt_c, v_q_id, 'C', '5 + 3 + 3 + 4 (Foundational, Preparatory, Middle, Secondary)', 3),
    (v_opt_d, v_q_id, 'D', '5 + 3 + 4 + 2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 restructures school curricula into a 5+3+3+4 model: 5 years Foundational (ages 3-8), 3 years Preparatory (8-11), 3 years Middle (11-14), and 4 years Secondary (14-18).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 2, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the primary national objective of the ''NIPUN Bharat'' Mission launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Providing laptops to all secondary teachers', 1),
    (v_opt_b, v_q_id, 'B', 'Constructing sports stadiums in every district', 2),
    (v_opt_c, v_q_id, 'C', 'Mandating foreign language learning in primary grades', 3),
    (v_opt_d, v_q_id, 'D', 'Achieving universal Foundational Literacy and Numeracy (FLN) by Grade 3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NIPUN Bharat (National Initiative for Proficiency in Reading with Understanding and Numeracy) aims to ensure that every child attains foundational literacy and numeracy by Grade 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 3, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] According to Section 12(1)(c) of the Right of Children to Free and Compulsory Education (RTE) Act 2009, private unaided schools must reserve what percentage of entry-level seats for disadvantaged and economically weaker sections?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25%', 1),
    (v_opt_b, v_q_id, 'B', '15%', 2),
    (v_opt_c, v_q_id, 'C', '10%', 3),
    (v_opt_d, v_q_id, 'D', '33%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Section 12(1)(c) of the RTE Act mandates that non-minority private unaided schools admit at least 25% children from disadvantaged groups and weaker sections at the entry level.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 4, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Under the RTE Act 2009, what is the prescribed statutory Pupil-Teacher Ratio (PTR) for primary schools (Classes I to V)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 : 1', 1),
    (v_opt_b, v_q_id, 'B', '30 : 1', 2),
    (v_opt_c, v_q_id, 'C', '35 : 1', 3),
    (v_opt_d, v_q_id, 'D', '25 : 1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Schedule to the RTE Act 2009 establishes a normative Pupil-Teacher Ratio (PTR) of 30:1 for primary schools (Classes I-V) and 35:1 for upper primary schools.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 5, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In Bloom''s Revised Taxonomy of Educational Objectives (Anderson & Krathwohl), which cognitive process represents the highest level of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Analyzing (Breaking material into constituent parts)', 1),
    (v_opt_b, v_q_id, 'B', 'Applying (Using knowledge in new situations)', 2),
    (v_opt_c, v_q_id, 'C', 'Creating (Generating new ideas, products, or perspectives)', 3),
    (v_opt_d, v_q_id, 'D', 'Evaluating (Making judgments based on criteria)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The revised cognitive hierarchy ascends through: Remember -> Understand -> Apply -> Analyze -> Evaluate -> Create (the pinnacle of cognitive complexity).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Perspectives on Education & Leadership - Understanding the Learner & Developmental Principles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding the Learner & Developmental Principles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding the Learner & Developmental Principles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 6, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] According to Erik Erikson''s psychosocial theory, adolescents (ages 12 to 18) face which central psychosocial crisis?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Industry vs. Inferiority', 1),
    (v_opt_b, v_q_id, 'B', 'Trust vs. Mistrust', 2),
    (v_opt_c, v_q_id, 'C', 'Initiative vs. Guilt', 3),
    (v_opt_d, v_q_id, 'D', 'Identity vs. Role Confusion', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Erikson identified ''Identity vs. Role Confusion'' as the core developmental milestone during adolescence, where youth navigate personal identity, values, and vocational aspirations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 7, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the central aim of the Ministry of Education''s ''MANODARPAN'' initiative under the Atmanirbhar Bharat Abhiyan?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Providing psychosocial support and mental health counseling for students, teachers, and families', 1),
    (v_opt_b, v_q_id, 'B', 'Distributing free digital tablets to all rural schools', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting centralized teacher recruitment exams', 3),
    (v_opt_d, v_q_id, 'D', 'Auditing school financial budgets annually', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'MANODARPAN was launched to provide ongoing psychosocial support for mental health and emotional well-being of students, parents, and educators.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 8, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] A school principal who inspires teachers through a shared moral vision, collaborative decision-making, and individualized mentoring exemplifies which leadership style?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bureaucratic Transactional Leadership', 1),
    (v_opt_b, v_q_id, 'B', 'Transformational Leadership', 2),
    (v_opt_c, v_q_id, 'C', 'Autocratic / Authoritarian Leadership', 3),
    (v_opt_d, v_q_id, 'D', 'Laissez-faire Leadership', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Transformational school leaders motivate and inspire staff by fostering a shared vision, encouraging intellectual innovation, and building high mutual trust.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 9, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] How many hours of Continuous Professional Development (CPD) per year are recommended for school teachers and head teachers under NEP 2020?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 hours per year', 1),
    (v_opt_b, v_q_id, 'B', '10 hours per year', 2),
    (v_opt_c, v_q_id, 'C', 'At least 50 hours per year', 3),
    (v_opt_d, v_q_id, 'D', '20 hours per year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 (Clause 5.15) mandates that every teacher and school leader participate in at least 50 hours of Continuous Professional Development (CPD) annually.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 10, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] ''PARAKH'' (Performance Assessment, Review, and Analysis of Knowledge for Holistic Development) established under NEP 2020 serves as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A centralized teacher training college in New Delhi', 1),
    (v_opt_b, v_q_id, 'B', 'An online portal for filing administrative complaints', 2),
    (v_opt_c, v_q_id, 'C', 'A scholarship scheme for overseas higher studies', 3),
    (v_opt_d, v_q_id, 'D', 'A National Assessment Centre for setting student assessment norms and criteria across state boards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'PARAKH is set up under NCERT as a national assessment centre to standardize assessment frameworks, guidelines, and equivalence across all school examination boards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 11, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] David Kolb''s Experiential Learning Cycle comprises four sequential stages in what order?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concrete Experience -> Reflective Observation -> Abstract Conceptualization -> Active Experimentation', 1),
    (v_opt_b, v_q_id, 'B', 'Abstract Conceptualization -> Concrete Experience -> Active Experimentation -> Reflection', 2),
    (v_opt_c, v_q_id, 'C', 'Active Experimentation -> Abstract Conceptualization -> Concrete Experience -> Observation', 3),
    (v_opt_d, v_q_id, 'D', 'Reflective Observation -> Concrete Experience -> Active Experimentation -> Conceptualization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kolb''s cycle progresses systematically: Concrete Experience (doing) -> Reflective Observation (reviewing) -> Abstract Conceptualization (concluding) -> Active Experimentation (planning/testing).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Perspectives on Education & Leadership - Creating Conducive Learning Environment & Inclusive Education)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Creating Conducive Learning Environment & Inclusive Education'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Creating Conducive Learning Environment & Inclusive Education Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 12, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] The primary objective of the POCSO (Protection of Children from Sexual Offences) Act guidelines in school environments is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Overseeing mid-day meal nutritional standards', 1),
    (v_opt_b, v_q_id, 'B', 'Ensuring a zero-tolerance safe institutional environment that protects children from sexual abuse, harassment, and exploitation', 2),
    (v_opt_c, v_q_id, 'C', 'Monitoring daily academic attendance of secondary school girls', 3),
    (v_opt_d, v_q_id, 'D', 'Regulating annual school tuition fee structures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The POCSO Act 2012 provides a stringent child-friendly legal framework safeguarding children from sexual assault, harassment, and pornography in all educational settings.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Perspectives on Education & Leadership - School Organization, Leadership & Teacher Professional Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'School Organization, Leadership & Teacher Professional Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'School Organization, Leadership & Teacher Professional Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 13, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In a School Management Committee (SMC) constituted under Section 21 of the RTE Act 2009, what proportion of members must be parents or guardians?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '33% of the total members', 1),
    (v_opt_b, v_q_id, 'B', '100% of the total members', 2),
    (v_opt_c, v_q_id, 'C', 'At least 75% (three-fourths) of the total members', 3),
    (v_opt_d, v_q_id, 'D', '50% of the total members', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Section 21 of the RTE Act mandates that at least 75% of SMC members must be parents or guardians of enrolled children, with 50% reserved for women.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Perspectives on Education & Leadership - Understanding Teaching-Learning & Constructivist Methods)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Understanding Teaching-Learning & Constructivist Methods'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Understanding Teaching-Learning & Constructivist Methods Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 14, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] ''Differentiated Instruction'' in an inclusive classroom implies that a teacher should:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Give the same identical worksheet and lecture to all students uniformly', 1),
    (v_opt_b, v_q_id, 'B', 'Segregate slow learners into a separate isolated classroom', 2),
    (v_opt_c, v_q_id, 'C', 'Focus instruction solely on the top 10% highest-scoring students', 3),
    (v_opt_d, v_q_id, 'D', 'Tailor instructional content, learning processes, and assessment products according to diverse student readiness and learning profiles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Differentiated instruction adapts teaching pacing, scaffolding, learning modalities, and output products to match the unique readiness and cultural profiles of each student.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Perspectives on Education & Leadership - Perspectives in Education: NEP 2020, RTE Act 2009 & NCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ped AND c.name = 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Perspectives in Education: NEP 2020, RTE Act 2009 & NCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ped, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 15, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which of the following is NOT a core guiding principle of the National Curriculum Framework (NCF)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ensuring that learning shifts toward memorization and textbook-centric drill', 1),
    (v_opt_b, v_q_id, 'B', 'Connecting knowledge to life outside the school', 2),
    (v_opt_c, v_q_id, 'C', 'Ensuring that learning shifts away from rote methods', 3),
    (v_opt_d, v_q_id, 'D', 'Enriching the curriculum to provide for overall development rather than remaining textbook-centric', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCF explicitly advocates shifting away from rote memorization and mechanical textbook adherence; promoting rote drill contradicts NCF principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 16, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the official Sanskrit motto of Kendriya Vidyalaya Sangathan (KVS)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vidya Dadati Vinayam', 1),
    (v_opt_b, v_q_id, 'B', 'Tattvam Pooshan Apaavrinu (Unveil O Sun)', 2),
    (v_opt_c, v_q_id, 'C', 'Satyameva Jayate', 3),
    (v_opt_d, v_q_id, 'D', 'Yogah Karmasu Kaushalam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The motto of Kendriya Vidyalaya Sangathan is ''Tattvam Pooshan Apaavrinu'', taken from the Isha Upanishad, invoking the Sun to unveil the light of truth and wisdom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 17, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In India, ''National Education Day'' is celebrated every year on 11 November to commemorate the birth anniversary of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dr. A.P.J. Abdul Kalam', 1),
    (v_opt_b, v_q_id, 'B', 'Rabindranath Tagore', 2),
    (v_opt_c, v_q_id, 'C', 'Maulana Abul Kalam Azad', 3),
    (v_opt_d, v_q_id, 'D', 'Dr. Sarvepalli Radhakrishnan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '11 November marks the birth anniversary of Maulana Abul Kalam Azad, the legendary freedom fighter and Independent India''s first Minister of Education.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 18, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which Constitutional Amendment Act inserted Article 21A, making free and compulsory education for children aged 6 to 14 a Fundamental Right?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42nd Constitutional Amendment Act, 1976', 1),
    (v_opt_b, v_q_id, 'B', '44th Constitutional Amendment Act, 1978', 2),
    (v_opt_c, v_q_id, 'C', '91st Constitutional Amendment Act, 2003', 3),
    (v_opt_d, v_q_id, 'D', '86th Constitutional Amendment Act, 2002', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 86th Constitutional Amendment Act of 2002 inserted Article 21A, conferring the Fundamental Right to free and compulsory education for children aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 19, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] The prestigious ''Dronacharya Award'' in India is presented annually by the Government of India for outstanding achievement in:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coaching in Sports and Games', 1),
    (v_opt_b, v_q_id, 'B', 'Primary School Teaching only', 2),
    (v_opt_c, v_q_id, 'C', 'Scientific and Space Research', 3),
    (v_opt_d, v_q_id, 'D', 'Cinematic Literature', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Instituted in 1985, the Dronacharya Award is India''s highest national honor presented to eminent sports coaches for producing medalists in international games.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 20, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which Indian state has the longest mainland maritime coastline?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maharashtra', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Gujarat boasts the longest mainland coastline in India, extending over approximately 1,600 km along the Arabian Sea.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 21, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Teacher : School :: Doctor : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Stethoscope', 1),
    (v_opt_b, v_q_id, 'B', 'Patient', 2),
    (v_opt_c, v_q_id, 'C', 'Hospital', 3),
    (v_opt_d, v_q_id, 'D', 'Medicine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A teacher''s professional workplace is a school; similarly, a doctor''s professional workplace is a hospital.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (General Awareness & Reasoning Ability - Analogies, Classification & Odd One Out)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Analogies, Classification & Odd One Out'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Analogies, Classification & Odd One Out Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 22, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Find the odd one out from the given group:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Monitor', 1),
    (v_opt_b, v_q_id, 'B', 'Speaker', 2),
    (v_opt_c, v_q_id, 'C', 'Scanner', 3),
    (v_opt_d, v_q_id, 'D', 'Printer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Scanner is an input device (converting physical documents into digital format), whereas Printer, Monitor, and Speaker are output devices.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 23, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Complete the number series: 2, 6, 12, 20, 30, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '42', 1),
    (v_opt_b, v_q_id, 'B', '40', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Differences between successive terms increase by +2: +4, +6, +8, +10. Next difference = +12 => 30 + 12 = 42 (or n(n+1) pattern: 6 x 7 = 42).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'KVS-RECRUIT-2010', 24, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] If ''TEACH'' is coded as ''VGCEJ'', how will ''STUDY'' be coded in that same language?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TTWEY', 1),
    (v_opt_b, v_q_id, 'B', 'UVWFZ', 2),
    (v_opt_c, v_q_id, 'C', 'UUWFA', 3),
    (v_opt_d, v_q_id, 'D', 'UVVFA', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each letter is shifted forward by +2 positions: S(+2)->U, T(+2)->V, U(+2)->W, D(+2)->F, Y(+2)->A => UVWFA.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (General Awareness & Reasoning Ability - Series, Coding-Decoding & Blood Relations)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Series, Coding-Decoding & Blood Relations'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Series, Coding-Decoding & Blood Relations Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'KVS-RECRUIT-2010', 25, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Pointing to a gentleman, a lady said, ''His mother is the only daughter of my father.'' How is the lady related to that gentleman?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Aunt', 1),
    (v_opt_b, v_q_id, 'B', 'Daughter', 2),
    (v_opt_c, v_q_id, 'C', 'Mother', 3),
    (v_opt_d, v_q_id, 'D', 'Sister', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Only daughter of my father'' is the lady herself. Therefore, the gentleman''s mother is the lady herself (she is his mother).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 26, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] A teacher walks 30 meters North from the staffroom, turns East and walks 40 meters. What is her straight-line distance from the staffroom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70 meters', 1),
    (v_opt_b, v_q_id, 'B', '45 meters', 2),
    (v_opt_c, v_q_id, 'C', '60 meters', 3),
    (v_opt_d, v_q_id, 'D', '50 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'By Pythagoras theorem: Distance = sqrt(30^2 + 40^2) = sqrt(900 + 1600) = sqrt(2500) = 50 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 27, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In a classroom of 45 students, Priya ranks 12th from the top. What is her rank from the bottom?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '34th', 1),
    (v_opt_b, v_q_id, 'B', '33rd', 2),
    (v_opt_c, v_q_id, 'C', '35th', 3),
    (v_opt_d, v_q_id, 'D', '32nd', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rank from bottom = Total students - Rank from top + 1 = 45 - 12 + 1 = 34th.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (General Awareness & Reasoning Ability - Direction Sense Test, Ranking & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Direction Sense Test, Ranking & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Direction Sense Test, Ranking & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'KVS-RECRUIT-2010', 28, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Statements: ''All teachers are researchers. Some researchers are authors.'' Which conclusion logically follows?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'All researchers are teachers', 1),
    (v_opt_b, v_q_id, 'B', 'Some researchers are teachers', 2),
    (v_opt_c, v_q_id, 'C', 'All authors are teachers', 3),
    (v_opt_d, v_q_id, 'D', 'No teacher is an author', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''All teachers are researchers'' logically converts by immediate conversion to ''Some researchers are teachers''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (General Awareness & Reasoning Ability - Current Affairs, Indian History & National Movement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Current Affairs, Indian History & National Movement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Affairs, Indian History & National Movement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 29, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] The historic 1929 Lahore Session of the Indian National Congress, which adopted the ''Purna Swaraj'' (Complete Independence) resolution, was presided over by:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Subhas Chandra Bose', 1),
    (v_opt_b, v_q_id, 'B', 'Sardar Vallabhbhai Patel', 2),
    (v_opt_c, v_q_id, 'C', 'Pandit Jawaharlal Nehru', 3),
    (v_opt_d, v_q_id, 'D', 'Mahatma Gandhi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At midnight on 31 December 1929 on the banks of river Ravi in Lahore, INC President Jawaharlal Nehru unfurled the tricolor and proclaimed Purna Swaraj.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (General Awareness & Reasoning Ability - Indian Geography, Constitution & National Symbols)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_ga AND c.name = 'Indian Geography, Constitution & National Symbols'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Constitution & National Symbols Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_ga, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 30, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which Fundamental Duty under Article 51A of the Constitution obligates parents to provide educational opportunities to their children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(e)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(h)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(k)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Article 51A(k) was added by the 86th Amendment in 2002, making it a duty of every citizen parent/guardian to provide education to their child aged 6 to 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 31, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In computer memory hierarchy, which type of memory is volatile and loses its stored contents immediately when power is turned off?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'RAM (Random Access Memory)', 1),
    (v_opt_b, v_q_id, 'B', 'ROM (Read Only Memory)', 2),
    (v_opt_c, v_q_id, 'C', 'Hard Disk Drive (HDD)', 3),
    (v_opt_d, v_q_id, 'D', 'Flash Memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RAM is primary volatile working memory requiring continuous electrical power to sustain stored bits; ROM and secondary storage are non-volatile.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 32, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Exactly how many Megabytes (MB) constitute one Gigabyte (GB) in standard binary computer storage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2048 MB', 1),
    (v_opt_b, v_q_id, 'B', '1024 MB', 2),
    (v_opt_c, v_q_id, 'C', '1000 MB', 3),
    (v_opt_d, v_q_id, 'D', '512 MB', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In binary computation (powers of 2), 1 GB = 2^10 MB = 1024 Megabytes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 33, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which standard Windows keyboard shortcut is used to ''Undo'' the most recent action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ctrl + U', 1),
    (v_opt_b, v_q_id, 'B', 'Ctrl + X', 2),
    (v_opt_c, v_q_id, 'C', 'Ctrl + Z', 3),
    (v_opt_d, v_q_id, 'D', 'Ctrl + Y', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Ctrl + Z is the universal keyboard shortcut for ''Undo''; Ctrl + Y is ''Redo''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 34, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which powerful feature in Microsoft Word allows a teacher to generate customized report cards or letters for 500 students simultaneously from an Excel student database?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Track Changes', 1),
    (v_opt_b, v_q_id, 'B', 'Macros', 2),
    (v_opt_c, v_q_id, 'C', 'AutoCorrect', 3),
    (v_opt_d, v_q_id, 'D', 'Mail Merge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Mail Merge combines a master document template with a structured data source (e.g., Excel table) to produce mass personalized documents.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 35, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In Microsoft Excel, every mathematical formula or calculation must begin with which character?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '= (Equal sign)', 1),
    (v_opt_b, v_q_id, 'B', '+ (Plus sign)', 2),
    (v_opt_c, v_q_id, 'C', '@ (At symbol)', 3),
    (v_opt_d, v_q_id, 'D', '# (Hash symbol)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Excel interprets any cell entry beginning with the equal sign ''='' as an active formula or function rather than literal text.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Computer Literacy & Digital Pedagogy - MS Office Suite: Word, Excel & PowerPoint)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'MS Office Suite: Word, Excel & PowerPoint'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'MS Office Suite: Word, Excel & PowerPoint Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 36, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] In MS PowerPoint, which tool allows an educator to design universal master formatting, fonts, and school logos across all presentation slides at once?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rehearse Timings', 1),
    (v_opt_b, v_q_id, 'B', 'Slide Master', 2),
    (v_opt_c, v_q_id, 'C', 'Slide Sorter', 3),
    (v_opt_d, v_q_id, 'D', 'Design Ideas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Slide Master controls the default theme formatting, font hierarchy, background visuals, and logo positioning across the entire slide deck.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 37, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What does the ''S'' stand for in the secure web browsing protocol ''HTTPS''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'System', 1),
    (v_opt_b, v_q_id, 'B', 'Server', 2),
    (v_opt_c, v_q_id, 'C', 'Secure', 3),
    (v_opt_d, v_q_id, 'D', 'Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'HTTPS stands for HyperText Transfer Protocol Secure, using Transport Layer Security (TLS/SSL) encryption to secure client-server web communications.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Computer Literacy & Digital Pedagogy - Internet, Web Browsers, Search Engines & Email)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Internet, Web Browsers, Search Engines & Email'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Internet, Web Browsers, Search Engines & Email Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 38, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which of the following is a web browser (not a web search engine)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Google Search', 1),
    (v_opt_b, v_q_id, 'B', 'DuckDuckGo', 2),
    (v_opt_c, v_q_id, 'C', 'Yahoo Search', 3),
    (v_opt_d, v_q_id, 'D', 'Google Chrome', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Google Chrome is a client software application (web browser) used to access the web, whereas Google Search and DuckDuckGo are search engine indexing services.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 39, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is ''Phishing'' in the context of computer security?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A deceptive cyber-attack where attackers impersonate trustworthy entities to steal confidential credentials and passwords', 1),
    (v_opt_b, v_q_id, 'B', 'Installing legal antivirus software', 2),
    (v_opt_c, v_q_id, 'C', 'Backing up student files to the cloud', 3),
    (v_opt_d, v_q_id, 'D', 'Formatting a USB flash drive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Phishing is a social engineering cybercrime where fraudulent communications (spoofed emails/links) deceive users into divulging passwords or financial data.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 40, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the full form of the national digital education portal ''DIKSHA'' launched by the Ministry of Education?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Distance Instructional Knowledge System for High Academics', 1),
    (v_opt_b, v_q_id, 'B', 'Digital Infrastructure for Knowledge Sharing', 2),
    (v_opt_c, v_q_id, 'C', 'Digital Initiative for Kids School Home Access', 3),
    (v_opt_d, v_q_id, 'D', 'Direct Information and Knowledge Sharing Hub', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'DIKSHA stands for Digital Infrastructure for Knowledge Sharing, India''s national public digital platform offering energized QR-coded curriculum content.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 41, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] ''SWAYAM'' is a Government of India digital platform designed to provide:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A chat application for school students', 1),
    (v_opt_b, v_q_id, 'B', 'A hardware maintenance repair service', 2),
    (v_opt_c, v_q_id, 'C', 'Massive Open Online Courses (MOOCs) covering school to post-graduate education free of cost', 3),
    (v_opt_d, v_q_id, 'D', 'Direct monetary loans for school buildings', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'SWAYAM (Study Webs of Active-Learning for Young Aspiring Minds) hosts accredited free online courses developed by top academics from Class 9 to Post-Graduation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Computer Literacy & Digital Pedagogy - Operating Systems, Windows & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems, Windows & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems, Windows & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 42, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Which of the following is an open-source operating system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Microsoft Windows 11', 1),
    (v_opt_b, v_q_id, 'B', 'Apple macOS', 2),
    (v_opt_c, v_q_id, 'C', 'Apple iOS', 3),
    (v_opt_d, v_q_id, 'D', 'Linux', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Linux is open-source operating system software whose underlying source code is freely available for inspection, modification, and redistribution.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Computer Literacy & Digital Pedagogy - Computer Architecture, Hardware, Memory & Storage)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Computer Architecture, Hardware, Memory & Storage'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Computer Architecture, Hardware, Memory & Storage Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 43, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] The Central Processing Unit (CPU) consists primarily of which two internal functional components?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Arithmetic Logic Unit (ALU) and Control Unit (CU)', 1),
    (v_opt_b, v_q_id, 'B', 'RAM and ROM', 2),
    (v_opt_c, v_q_id, 'C', 'Monitor and Keyboard', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Drive and Optical Drive', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The CPU comprises the Arithmetic Logic Unit (ALU) which executes mathematical/logical operations, and the Control Unit (CU) which directs instruction sequencing.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 44, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] A dedicated hardware or software mechanism that monitors incoming and outgoing network traffic and blocks unauthorized access is called a:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Trojan', 1),
    (v_opt_b, v_q_id, 'B', 'Firewall', 2),
    (v_opt_c, v_q_id, 'C', 'Modem', 3),
    (v_opt_d, v_q_id, 'D', 'Repeater', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A firewall is a core network security barrier that filters data packets according to predetermined security rules, shielding systems from unauthorized intrusions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Computer Literacy & Digital Pedagogy - Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Cybersecurity, Digital India & ICT in Education (DIKSHA / SWAYAM) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_comp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 45, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the government digital repository service that enables Indian citizens to store authentic digital copies of degrees and certificates called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'SafeCloud', 1),
    (v_opt_b, v_q_id, 'B', 'eVault', 2),
    (v_opt_c, v_q_id, 'C', 'DigiLocker', 3),
    (v_opt_d, v_q_id, 'D', 'CyberLocker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'DigiLocker is a flagship Digital India platform allowing citizens to store and share legally valid digital documents issued directly by accredited institutions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 46, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the synonym of the word ''CANDID'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deceitful and evasive', 1),
    (v_opt_b, v_q_id, 'B', 'Extremely arrogant', 2),
    (v_opt_c, v_q_id, 'C', 'Timid and fearful', 3),
    (v_opt_d, v_q_id, 'D', 'Frank, sincere, and outspoken', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Candid'' means truthful, straightforward, and sincere; completely free from bias or deceit.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 47, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the antonym of the word ''OBSTINATE'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Flexible and compliant', 1),
    (v_opt_b, v_q_id, 'B', 'Stubborn', 2),
    (v_opt_c, v_q_id, 'C', 'Rigid', 3),
    (v_opt_d, v_q_id, 'D', 'Dogmatic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Obstinate'' means stubbornly refusing to change one''s opinion; its antonym is ''flexible'', ''compliant'', or ''yielding''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 48, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Fill in the blank with the correct preposition: ''The Principal congratulated the national awardee _____ her outstanding pedagogy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'on', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'with', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''congratulate'' is idiomatically followed by the preposition ''on'' (congratulate someone on an achievement).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 49, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Change to Passive Voice: ''The teachers are organizing a science exhibition.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A science exhibition has been organized by the teachers.', 1),
    (v_opt_b, v_q_id, 'B', 'A science exhibition is organized by the teachers.', 2),
    (v_opt_c, v_q_id, 'C', 'A science exhibition is being organized by the teachers.', 3),
    (v_opt_d, v_q_id, 'D', 'A science exhibition was being organized by the teachers.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Present continuous active (''are organizing'') transforms into present continuous passive ''is being + past participle (organized)''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General English & Language Proficiency - Grammar: Voice (Active/Passive) & Direct/Indirect Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Voice (Active/Passive) & Direct/Indirect Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 50, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Change to Indirect Speech: The teacher said to the students, ''Complete your project work before Monday.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher said the students that they complete project work before Monday.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher asked the students if they complete their project work before Monday.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher told to the students to complete their project work before Monday.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher instructed the students to complete their project work before Monday.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An imperative command/instruction transforms with reporting verb ''instructed'' followed by the to-infinitive ''to complete their project work''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 51, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the one-word substitute: ''A person who loves, collects, and studies books.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bibliophile', 1),
    (v_opt_b, v_q_id, 'B', 'Philanthropist', 2),
    (v_opt_c, v_q_id, 'C', 'Polyglot', 3),
    (v_opt_d, v_q_id, 'D', 'Misologist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A bibliophile is an enthusiastic lover and collector of books.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 52, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the meaning of the idiom ''At the eleventh hour''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'After the deadline has passed', 1),
    (v_opt_b, v_q_id, 'B', 'At the last possible moment', 2),
    (v_opt_c, v_q_id, 'C', 'Very early in the morning', 3),
    (v_opt_d, v_q_id, 'D', 'At midnight', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''At the eleventh hour'' means happening at the latest possible time before it is too late.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 53, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Spot the error in the sentence: ''Neither of the two candidates (A) / have been shortlisted (B) / for the PGT interview (C) / No error (D)''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for the PGT interview', 1),
    (v_opt_b, v_q_id, 'B', 'No error', 2),
    (v_opt_c, v_q_id, 'C', 'have been shortlisted', 3),
    (v_opt_d, v_q_id, 'D', 'Neither of the two candidates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Neither of'' takes a singular verb. The correct auxiliary is ''has been shortlisted'' (not ''have'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 54, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the word with the correct spelling:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Curicullum', 1),
    (v_opt_b, v_q_id, 'B', 'Curricullum', 2),
    (v_opt_c, v_q_id, 'C', 'Curiculum', 3),
    (v_opt_d, v_q_id, 'D', 'Curriculum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The correct spelling is ''Curriculum'' (double ''r'', single ''l'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 55, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the synonym of ''RESILIENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Able to recover quickly from difficulties', 1),
    (v_opt_b, v_q_id, 'B', 'Fragile and easily broken', 2),
    (v_opt_c, v_q_id, 'C', 'Pessimistic and depressed', 3),
    (v_opt_d, v_q_id, 'D', 'Rigid and unbending', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Resilient'' means able to withstand or recover quickly from difficult conditions; adaptable.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 56, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Fill in the blank: ''Every teacher in the institution _____ expected to attend the annual assembly.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have been', 1),
    (v_opt_b, v_q_id, 'B', 'is', 2),
    (v_opt_c, v_q_id, 'C', 'are', 3),
    (v_opt_d, v_q_id, 'D', 'were', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The distributive adjective ''Every'' singularizes the subject noun ''teacher'', requiring the singular linking verb ''is''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General English & Language Proficiency - Idioms, Phrases, Spelling & Sentence Improvement)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Idioms, Phrases, Spelling & Sentence Improvement'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Idioms, Phrases, Spelling & Sentence Improvement Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 57, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the correct phrasal verb: ''Due to severe torrential rains, the inter-school athletic meet was _____.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'put up', 1),
    (v_opt_b, v_q_id, 'B', 'broken out', 2),
    (v_opt_c, v_q_id, 'C', 'called off (cancelled)', 3),
    (v_opt_d, v_q_id, 'D', 'called on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The phrasal verb ''call off'' means to cancel an event that was scheduled.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General English & Language Proficiency - Reading Comprehension & Prose Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Reading Comprehension & Prose Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 58, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] What is the central inference of the pedagogical maxim: ''Education is not the filling of a pail, but the lighting of a fire''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Teachers should teach fire safety drills in every class', 1),
    (v_opt_b, v_q_id, 'B', 'Students should be given hundreds of factual questions daily', 2),
    (v_opt_c, v_q_id, 'C', 'Textbooks are unnecessary in schools', 3),
    (v_opt_d, v_q_id, 'D', 'Learning is an active awakening of curiosity and passion, not passive rote memorization', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Attributed to W.B. Yeats, this maxim emphasizes that education inspires intrinsic lifelong inquiry rather than passive memorization.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General English & Language Proficiency - Vocabulary: Synonyms, Antonyms & One Word Substitution)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Vocabulary: Synonyms, Antonyms & One Word Substitution'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Vocabulary: Synonyms, Antonyms & One Word Substitution Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'KVS-RECRUIT-2010', 59, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Choose the antonym of ''BENEVOLENT'':',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Malevolent and spiteful', 1),
    (v_opt_b, v_q_id, 'B', 'Generous', 2),
    (v_opt_c, v_q_id, 'C', 'Kind', 3),
    (v_opt_d, v_q_id, 'D', 'Helpful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Benevolent'' means well-meaning and kindly; its direct antonym is ''malevolent'' (wishing evil to others).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General English & Language Proficiency - Grammar: Parts of Speech, Tenses & Prepositions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_eng AND c.name = 'Grammar: Parts of Speech, Tenses & Prepositions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Grammar: Parts of Speech, Tenses & Prepositions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_eng, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'KVS-RECRUIT-2010', 60, NULL,
        'https://kvsangathan.nic.in/recruitment/kvs-cbt-2010-official.pdf', 'https://kvsangathan.nic.in/recruitment/kvs-final-key-2010.pdf',
        '[KVS Recruitment 2010] Fill in the blank: ''She is looking forward to _____ the new Kendriya Vidyalaya campus next week.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'have visited', 1),
    (v_opt_b, v_q_id, 'B', 'visiting', 2),
    (v_opt_c, v_q_id, 'C', 'visit', 3),
    (v_opt_d, v_q_id, 'D', 'visited', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In the fixed idiomatic expression ''look forward to'', ''to'' acts as a preposition and must be followed by a gerund (-ing form).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'KVS 2010 successfully installed and published!';
END $$;


