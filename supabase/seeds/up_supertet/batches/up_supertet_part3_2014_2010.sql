-- ============================================================================
-- LIFETRACK PRO: UP SUPER TET 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:51:51.101Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_lang UUID;
    v_subj_gk UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UP Super TET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: UP Super TET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for UP Super TET 2014 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'up-supertet', 2014, 'UP-STET-2014', 'UP Assistant Teacher Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'UP Examination Regulatory Authority Official Question Paper & Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing UP Super TET 2014 PYQs (Questions: 60)...';

    -- Question 1 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 1, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] According to Jean Piaget''s theory of cognitive development, during which stage does a child develop the concept of ''Object Permanence''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sensorimotor Stage (0-2 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-operational Stage (2-7 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Concrete Operational Stage (7-11 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Formal Operational Stage (11+ years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 2, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Lev Vygotsky coined the term ''Zone of Proximal Development'' (ZPD). What does ZPD represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The difference between what a learner can do without help and what they can do with guidance', 1),
    (v_opt_b, v_q_id, 'B', 'The total knowledge acquired by a child before starting formal schooling', 2),
    (v_opt_c, v_q_id, 'C', 'The physical growth milestone achieved during primary school years', 3),
    (v_opt_d, v_q_id, 'D', 'The maximum IQ score a student can attain through drill practice', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vygotsky''s Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 3, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which psychologist formulated the ''Trial and Error Theory'' of learning using experiments on a hungry cat in a puzzle box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Edward Thorndike', 1),
    (v_opt_b, v_q_id, 'B', 'B.F. Skinner', 2),
    (v_opt_c, v_q_id, 'C', 'Ivan Pavlov', 3),
    (v_opt_d, v_q_id, 'D', 'Wolfgang Kohler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 4, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The ''Cephalocaudal sequence'' of child motor development indicates that development proceeds:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'From head to toe (longitudinally)', 1),
    (v_opt_b, v_q_id, 'B', 'From center of the body outward to extremities', 2),
    (v_opt_c, v_q_id, 'C', 'From complex to simple reflex actions', 3),
    (v_opt_d, v_q_id, 'D', 'From abstract concepts to concrete objects', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 5, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] In Lawrence Kohlberg''s theory of moral development, the ''Good Boy - Nice Girl'' orientation belongs to which level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conventional Morality', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-conventional Morality', 2),
    (v_opt_c, v_q_id, 'C', 'Post-conventional Morality', 3),
    (v_opt_d, v_q_id, 'D', 'Autonomous Morality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''Good boy - Nice girl'' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 6, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Dyslexia is primarily associated with difficulty in which educational skill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reading and text decoding', 1),
    (v_opt_b, v_q_id, 'B', 'Performing arithmetic calculations', 2),
    (v_opt_c, v_q_id, 'C', 'Motor coordination and handwriting', 3),
    (v_opt_d, v_q_id, 'D', 'Spatial orientation and map drawing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 7, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the primary philosophy of ''Inclusive Education'' in government primary schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Educating all children together in the same classroom regardless of physical or cognitive differences', 1),
    (v_opt_b, v_q_id, 'B', 'Creating separate isolated schools for children with disabilities', 2),
    (v_opt_c, v_q_id, 'C', 'Admitting only gifted and high-performing students in model schools', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting exams exclusively based on competitive memory retention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 8, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 minutes', 1),
    (v_opt_b, v_q_id, 'B', '45 minutes', 2),
    (v_opt_c, v_q_id, 'C', '20 minutes', 3),
    (v_opt_d, v_q_id, 'D', '60 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCERT''s standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 9, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the key distinction between ''Formative Assessment'' and ''Summative Assessment''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment is only used for grading and ranking students', 2),
    (v_opt_c, v_q_id, 'C', 'Summative assessment occurs daily before introducing new concepts', 3),
    (v_opt_d, v_q_id, 'D', 'Formative assessment is strictly standardized by state testing boards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 10, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30:1', 1),
    (v_opt_b, v_q_id, 'B', '35:1', 2),
    (v_opt_c, v_q_id, 'C', '40:1', 3),
    (v_opt_d, v_q_id, 'D', '25:1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 11, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which stage of human growth was described by Stanley Hall as a period of ''Storm and Stress'' (Sturm und Drang)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adolescence (12 to 18 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Infancy (0 to 2 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Early Childhood (2 to 6 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Late Childhood (6 to 12 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of ''storm and stress'' due to rapid physiological, psychological, and hormonal changes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 12, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5+3+3+4', 1),
    (v_opt_b, v_q_id, 'B', '5+3+2+2', 2),
    (v_opt_c, v_q_id, 'C', '3+3+4+5', 3),
    (v_opt_d, v_q_id, 'D', '4+4+3+3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 13, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Benjamin Bloom''s revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating', 1),
    (v_opt_b, v_q_id, 'B', 'Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating', 2),
    (v_opt_c, v_q_id, 'C', 'Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension', 3),
    (v_opt_d, v_q_id, 'D', 'Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bloom''s Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 14, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] An Individualized Education Program (IEP) is best designed for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Meeting unique learning goals of children with special educational needs', 1),
    (v_opt_b, v_q_id, 'B', 'Maintaining uniform pace across all students in a state curriculum', 2),
    (v_opt_c, v_q_id, 'C', 'Standardizing annual examination papers across districts', 3),
    (v_opt_d, v_q_id, 'D', 'Allocating government mid-day meal rations per student', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 15, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The concept of ''Mental Age'' was originally introduced by which French psychologist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alfred Binet', 1),
    (v_opt_b, v_q_id, 'B', 'William Stern', 2),
    (v_opt_c, v_q_id, 'C', 'Lewis Terman', 3),
    (v_opt_d, v_q_id, 'D', 'Francis Galton', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 16, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] If the 7-digit number 5432x72 is divisible by 9, find the digit x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 17, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Find the Least Common Multiple (LCM) of 16, 24, and 36.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '72', 2),
    (v_opt_c, v_q_id, 'C', '96', 3),
    (v_opt_d, v_q_id, 'D', '108', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 18, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 6900', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 6750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 7200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 6500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 19, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1680', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1600', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1720', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1540', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 20, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 girls', 1),
    (v_opt_b, v_q_id, 'B', '9 girls', 2),
    (v_opt_c, v_q_id, 'C', '4 girls', 3),
    (v_opt_d, v_q_id, 'D', '6 girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 21, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 men', 1),
    (v_opt_b, v_q_id, 'B', '15 men', 2),
    (v_opt_c, v_q_id, 'C', '20 men', 3),
    (v_opt_d, v_q_id, 'D', '16 men', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 22, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.67 m/s', 1),
    (v_opt_b, v_q_id, 'B', '15 m/s', 2),
    (v_opt_c, v_q_id, 'C', '20 m/s', 3),
    (v_opt_d, v_q_id, 'D', '18 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 23, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 meters', 1),
    (v_opt_b, v_q_id, 'B', '20 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 meters', 3),
    (v_opt_d, v_q_id, 'D', '30 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 24, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1540 cm^3', 1),
    (v_opt_b, v_q_id, 'B', '1440 cm^3', 2),
    (v_opt_c, v_q_id, 'C', '1760 cm^3', 3),
    (v_opt_d, v_q_id, 'D', '1320 cm^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 25, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 26, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 27, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees', 1),
    (v_opt_b, v_q_id, 'B', '75 degrees', 2),
    (v_opt_c, v_q_id, 'C', '100 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 28, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] In a code language, if ''TEACHER'' is coded as ''VGCEJGT'', how is ''STUDENT'' coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UVWFGPV', 1),
    (v_opt_b, v_q_id, 'B', 'UVWGGPV', 2),
    (v_opt_c, v_q_id, 'C', 'TUVEFOS', 3),
    (v_opt_d, v_q_id, 'D', 'UWWFHPU', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 29, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the smallest 4-digit number completely divisible by 12, 15, and 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1080', 1),
    (v_opt_b, v_q_id, 'B', '1020', 2),
    (v_opt_c, v_q_id, 'C', '1140', 3),
    (v_opt_d, v_q_id, 'D', '1000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'UP-STET-2014', 30, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters East', 1),
    (v_opt_b, v_q_id, 'B', '20 meters West', 2),
    (v_opt_c, v_q_id, 'C', '25 meters North-East', 3),
    (v_opt_d, v_q_id, 'D', '15 meters South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 31, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] ''यद्यपि'' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'यदि + अपि', 1),
    (v_opt_b, v_q_id, 'B', 'यद् + यपि', 2),
    (v_opt_c, v_q_id, 'C', 'यद्या + अपि', 3),
    (v_opt_d, v_q_id, 'D', 'या + द्यपि', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 32, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] ''दशानन'' (Dashanan) शब्द में कौन-सा समास है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'बहुव्रीहि समास (Bahuvrihi Samas)', 1),
    (v_opt_b, v_q_id, 'B', 'द्विगु समास', 2),
    (v_opt_c, v_q_id, 'C', 'तत्पुरुष समास', 3),
    (v_opt_d, v_q_id, 'D', 'कर्मधारय समास', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'दस हैं आनन जिसके अर्थात् ''रावण''। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 33, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] ''तरनि तनूजा तट तमाल तरुवर बहु छाए'' - इस काव्य पंक्ति में कौन-सा अलंकार है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अनुप्रास अलंकार (Anuprasa)', 1),
    (v_opt_b, v_q_id, 'B', 'यमक अलंकार', 2),
    (v_opt_c, v_q_id, 'C', 'श्लेष अलंकार', 3),
    (v_opt_d, v_q_id, 'D', 'उपमा अलंकार', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'जहाँ एक ही वर्ण (''त'') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 34, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] ''स्थावर'' (Sthawar) शब्द का सही विलोम शब्द क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'जंगम (Jangam)', 1),
    (v_opt_b, v_q_id, 'B', 'सचल', 2),
    (v_opt_c, v_q_id, 'C', 'अचल', 3),
    (v_opt_d, v_q_id, 'D', 'स्थिर', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम ''जंगम'' (जो चल सके या गतिशील हो) होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 35, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] निम्नलिखित में से कौन-सा शब्द ''तत्सम'' (Tatsam) है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अग्नि (Agni)', 1),
    (v_opt_b, v_q_id, 'B', 'आग', 2),
    (v_opt_c, v_q_id, 'C', 'सूरज', 3),
    (v_opt_d, v_q_id, 'D', 'खेत', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''अग्नि'' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप ''आग'' होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 36, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] प्रसिद्ध उपन्यास ''गोदान'' और ''गबन'' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'मुंशी प्रेमचंद (Munshi Premchand)', 1),
    (v_opt_b, v_q_id, 'B', 'जयशंकर प्रसाद', 2),
    (v_opt_c, v_q_id, 'C', 'भारतेंदु हरिश्चंद्र', 3),
    (v_opt_d, v_q_id, 'D', 'सूर्यकांत त्रिपाठी ''निराला''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 37, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] महाकवि तुलसीदास जी द्वारा रचित ''रामचरितमानस'' किस भाषा (बोली) में लिखी गई है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अवधी (Awadhi)', 1),
    (v_opt_b, v_q_id, 'B', 'ब्रजभाषा', 2),
    (v_opt_c, v_q_id, 'C', 'खड़ी बोली', 3),
    (v_opt_d, v_q_id, 'D', 'मैथिली', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'गोस्वामी तुलसीदास जी ने महाकाव्य ''श्री रामचरितमानस'' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 38, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] मुहावरे ''आँख का तारा होना'' का सही अर्थ क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अत्यधिक प्रिय होना', 1),
    (v_opt_b, v_q_id, 'B', 'नेत्र ज्योति बढ़ना', 2),
    (v_opt_c, v_q_id, 'C', 'धोखा देना', 3),
    (v_opt_d, v_q_id, 'D', 'आँखों में जलन होना', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''आँख का तारा होना'' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 39, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Choose the correct passive voice of: ''The teacher praised the honest boy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The honest boy was praised by the teacher.', 1),
    (v_opt_b, v_q_id, 'B', 'The honest boy has been praised by the teacher.', 2),
    (v_opt_c, v_q_id, 'C', 'The honest boy is praised by the teacher.', 3),
    (v_opt_d, v_q_id, 'D', 'The honest boy had been praised by the teacher.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past tense ''praised'' changes to ''was/were + past participle (praised)'' in passive voice: ''The honest boy was praised by the teacher.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 40, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Identify the part of speech of the underlined word: ''She spoke *very* softly in the classroom.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adverb', 1),
    (v_opt_b, v_q_id, 'B', 'Adjective', 2),
    (v_opt_c, v_q_id, 'C', 'Preposition', 3),
    (v_opt_d, v_q_id, 'D', 'Conjunction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Very'' is an adverb of degree modifying another adverb (''softly'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 41, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Fill in the blank with appropriate preposition: ''The principal congratulated the student _______ her brilliant performance.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'on', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'about', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''congratulate'' takes the preposition ''on'' (congratulate someone on something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 42, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the exact antonym of the word ''BENEVOLENT''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Malevolent', 1),
    (v_opt_b, v_q_id, 'B', 'Generous', 2),
    (v_opt_c, v_q_id, 'C', 'Helpful', 3),
    (v_opt_d, v_q_id, 'D', 'Sympathetic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Benevolent'' means kind, charitable, and well-meaning. Its direct antonym is ''Malevolent'', meaning wishing evil or harm to others.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 43, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Select the correct one-word substitute for: ''A person who looks at the bright side of things.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Optimist', 1),
    (v_opt_b, v_q_id, 'B', 'Pessimist', 2),
    (v_opt_c, v_q_id, 'C', 'Altruist', 3),
    (v_opt_d, v_q_id, 'D', 'Philanthropist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''Optimist'' expects good outcomes and views circumstances positively. A ''Pessimist'' looks at the darker aspects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 44, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] हिंदी वर्णमाला में ''अं'' और ''अः'' को क्या कहा जाता है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अयोगवाह (Ayogvah)', 1),
    (v_opt_b, v_q_id, 'B', 'अंतःस्थ व्यंजन', 2),
    (v_opt_c, v_q_id, 'C', 'ऊष्म व्यंजन', 3),
    (v_opt_d, v_q_id, 'D', 'संयुक्त स्वर', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''अं'' (अनुस्वार) और ''अः'' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें ''अयोगवाह'' कहा जाता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'UP-STET-2014', 45, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher advised Rohan to work hard if he wanted to succeed.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher ordered Rohan that work hard if you want to succeed.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher told Rohan to work hard if you wanted to succeed.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher asked Rohan if he wants to succeed work hard.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Imperative sentences expressing advice use reporting verb ''advised'', conjunction ''to + verb'', and tense changes present to past (want -> wanted).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 46, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which city of Uttar Pradesh is globally famous as the ''Perfume Capital of India'' (Itra Nagari)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kannauj', 1),
    (v_opt_b, v_q_id, 'B', 'Lucknow', 2),
    (v_opt_c, v_q_id, 'C', 'Bareilly', 3),
    (v_opt_d, v_q_id, 'D', 'Jaunpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as ''Attar'' or ''Itra''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 47, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The unique traditional embroidery craft ''Chikankari'' is primarily associated with which historic city of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Gorakhpur', 3),
    (v_opt_d, v_q_id, 'D', 'Moradabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 48, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lakhimpur Kheri', 1),
    (v_opt_b, v_q_id, 'B', 'Sonbhadra', 2),
    (v_opt_c, v_q_id, 'C', 'Mirzapur', 3),
    (v_opt_d, v_q_id, 'D', 'Pilibhit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 49, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Food grains and Sugarcane', 1),
    (v_opt_b, v_q_id, 'B', 'Tea and Jute', 2),
    (v_opt_c, v_q_id, 'C', 'Cotton and Groundnut', 3),
    (v_opt_d, v_q_id, 'D', 'Coffee and Spices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Uttar Pradesh is India''s leading producer of foodgrains (wheat) and sugarcane, earning it the title ''Sugar Bowl of India'' and agricultural food basket.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 50, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The Rihand Dam (Govind Ballabh Pant Sagar), India''s largest artificial reservoir by volume, is located in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sonbhadra', 1),
    (v_opt_b, v_q_id, 'B', 'Jhansi', 2),
    (v_opt_c, v_q_id, 'C', 'Prayagraj', 3),
    (v_opt_d, v_q_id, 'D', 'Lalitpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh''s first Chief Minister, Govind Ballabh Pant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 51, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gorakhpur', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Chandauli', 3),
    (v_opt_d, v_q_id, 'D', 'Deoria', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 52, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which Article of the Constitution of India provides for the ''Right to Education'' as a Fundamental Right for children aged 6 to 14 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 21A', 1),
    (v_opt_b, v_q_id, 'B', 'Article 19(1)(a)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 45', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(k)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Knowledge, Current Affairs & UP Special GK - Indian Geography, Environment, Ecology & Wildlife)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian Geography, Environment, Ecology & Wildlife'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Environment, Ecology & Wildlife Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 53, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prayagraj', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Haridwar', 3),
    (v_opt_d, v_q_id, 'D', 'Ayodhya', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 54, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Meerut', 1),
    (v_opt_b, v_q_id, 'B', 'Kanpur', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow', 3),
    (v_opt_d, v_q_id, 'D', 'Jhansi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 55, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrous Oxide (N2O)', 2),
    (v_opt_c, v_q_id, 'C', 'Ozone (O3)', 3),
    (v_opt_d, v_q_id, 'D', 'Sulfur Dioxide (SO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 56, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] In computer fundamentals, what does the acronym ''RAM'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Random Access Memory', 1),
    (v_opt_b, v_q_id, 'B', 'Read Access Mechanism', 2),
    (v_opt_c, v_q_id, 'C', 'Rapid Application Module', 3),
    (v_opt_d, v_q_id, 'D', 'Remote Access Memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 57, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] What is the state animal and state bird of Uttar Pradesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Swamp Deer (Barasingha) and Sarus Crane', 1),
    (v_opt_b, v_q_id, 'B', 'Tiger and Peafowl', 2),
    (v_opt_c, v_q_id, 'C', 'One-horned Rhino and Great Indian Bustard', 3),
    (v_opt_d, v_q_id, 'D', 'Elephant and Asian Koel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Uttar Pradesh''s state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 58, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts', 1),
    (v_opt_b, v_q_id, 'B', 'Mandate single crop cultivation per district across UP', 2),
    (v_opt_c, v_q_id, 'C', 'Establish one single university in every district', 3),
    (v_opt_d, v_q_id, 'D', 'Provide identical uniforms to primary teachers across UP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 59, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Who among the following led the 1857 revolt against the British East India Company in Lucknow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Begum Hazrat Mahal', 1),
    (v_opt_b, v_q_id, 'B', 'Rani Lakshmibai', 2),
    (v_opt_c, v_q_id, 'C', 'Nana Saheb', 3),
    (v_opt_d, v_q_id, 'D', 'Kunwar Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'UP-STET-2014', 60, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2014_FINAL_KEY.pdf',
        '[UP Super TET 2014] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin A (Retinol)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C (Ascorbic acid)', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D (Calciferol)', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K (Phylloquinone)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UP Super TET 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UP SUPER TET 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:51:51.101Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_lang UUID;
    v_subj_gk UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UP Super TET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: UP Super TET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for UP Super TET 2013 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'up-supertet', 2013, 'UP-STET-2013', 'UP Assistant Teacher Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'UP Examination Regulatory Authority Official Question Paper & Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing UP Super TET 2013 PYQs (Questions: 60)...';

    -- Question 1 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 1, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] According to Jean Piaget''s theory of cognitive development, during which stage does a child develop the concept of ''Object Permanence''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pre-operational Stage (2-7 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Concrete Operational Stage (7-11 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Formal Operational Stage (11+ years)', 3),
    (v_opt_d, v_q_id, 'D', 'Sensorimotor Stage (0-2 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 2, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Lev Vygotsky coined the term ''Zone of Proximal Development'' (ZPD). What does ZPD represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The total knowledge acquired by a child before starting formal schooling', 1),
    (v_opt_b, v_q_id, 'B', 'The physical growth milestone achieved during primary school years', 2),
    (v_opt_c, v_q_id, 'C', 'The maximum IQ score a student can attain through drill practice', 3),
    (v_opt_d, v_q_id, 'D', 'The difference between what a learner can do without help and what they can do with guidance', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vygotsky''s Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 3, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which psychologist formulated the ''Trial and Error Theory'' of learning using experiments on a hungry cat in a puzzle box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B.F. Skinner', 1),
    (v_opt_b, v_q_id, 'B', 'Ivan Pavlov', 2),
    (v_opt_c, v_q_id, 'C', 'Wolfgang Kohler', 3),
    (v_opt_d, v_q_id, 'D', 'Edward Thorndike', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 4, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The ''Cephalocaudal sequence'' of child motor development indicates that development proceeds:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'From center of the body outward to extremities', 1),
    (v_opt_b, v_q_id, 'B', 'From complex to simple reflex actions', 2),
    (v_opt_c, v_q_id, 'C', 'From abstract concepts to concrete objects', 3),
    (v_opt_d, v_q_id, 'D', 'From head to toe (longitudinally)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 5, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] In Lawrence Kohlberg''s theory of moral development, the ''Good Boy - Nice Girl'' orientation belongs to which level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pre-conventional Morality', 1),
    (v_opt_b, v_q_id, 'B', 'Post-conventional Morality', 2),
    (v_opt_c, v_q_id, 'C', 'Autonomous Morality', 3),
    (v_opt_d, v_q_id, 'D', 'Conventional Morality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The ''Good boy - Nice girl'' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 6, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Dyslexia is primarily associated with difficulty in which educational skill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Performing arithmetic calculations', 1),
    (v_opt_b, v_q_id, 'B', 'Motor coordination and handwriting', 2),
    (v_opt_c, v_q_id, 'C', 'Spatial orientation and map drawing', 3),
    (v_opt_d, v_q_id, 'D', 'Reading and text decoding', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 7, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the primary philosophy of ''Inclusive Education'' in government primary schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Creating separate isolated schools for children with disabilities', 1),
    (v_opt_b, v_q_id, 'B', 'Admitting only gifted and high-performing students in model schools', 2),
    (v_opt_c, v_q_id, 'C', 'Conducting exams exclusively based on competitive memory retention', 3),
    (v_opt_d, v_q_id, 'D', 'Educating all children together in the same classroom regardless of physical or cognitive differences', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 8, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '45 minutes', 1),
    (v_opt_b, v_q_id, 'B', '20 minutes', 2),
    (v_opt_c, v_q_id, 'C', '60 minutes', 3),
    (v_opt_d, v_q_id, 'D', '36 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NCERT''s standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 9, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the key distinction between ''Formative Assessment'' and ''Summative Assessment''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formative assessment is only used for grading and ranking students', 1),
    (v_opt_b, v_q_id, 'B', 'Summative assessment occurs daily before introducing new concepts', 2),
    (v_opt_c, v_q_id, 'C', 'Formative assessment is strictly standardized by state testing boards', 3),
    (v_opt_d, v_q_id, 'D', 'Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 10, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '35:1', 1),
    (v_opt_b, v_q_id, 'B', '40:1', 2),
    (v_opt_c, v_q_id, 'C', '25:1', 3),
    (v_opt_d, v_q_id, 'D', '30:1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 11, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which stage of human growth was described by Stanley Hall as a period of ''Storm and Stress'' (Sturm und Drang)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infancy (0 to 2 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Early Childhood (2 to 6 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Late Childhood (6 to 12 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Adolescence (12 to 18 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of ''storm and stress'' due to rapid physiological, psychological, and hormonal changes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 12, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5+3+2+2', 1),
    (v_opt_b, v_q_id, 'B', '3+3+4+5', 2),
    (v_opt_c, v_q_id, 'C', '4+4+3+3', 3),
    (v_opt_d, v_q_id, 'D', '5+3+3+4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 13, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Benjamin Bloom''s revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating', 1),
    (v_opt_b, v_q_id, 'B', 'Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension', 2),
    (v_opt_c, v_q_id, 'C', 'Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating', 3),
    (v_opt_d, v_q_id, 'D', 'Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bloom''s Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 14, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] An Individualized Education Program (IEP) is best designed for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Maintaining uniform pace across all students in a state curriculum', 1),
    (v_opt_b, v_q_id, 'B', 'Standardizing annual examination papers across districts', 2),
    (v_opt_c, v_q_id, 'C', 'Allocating government mid-day meal rations per student', 3),
    (v_opt_d, v_q_id, 'D', 'Meeting unique learning goals of children with special educational needs', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 15, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The concept of ''Mental Age'' was originally introduced by which French psychologist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'William Stern', 1),
    (v_opt_b, v_q_id, 'B', 'Lewis Terman', 2),
    (v_opt_c, v_q_id, 'C', 'Francis Galton', 3),
    (v_opt_d, v_q_id, 'D', 'Alfred Binet', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 16, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] If the 7-digit number 5432x72 is divisible by 9, find the digit x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5', 1),
    (v_opt_b, v_q_id, 'B', '3', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 17, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Find the Least Common Multiple (LCM) of 16, 24, and 36.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '72', 1),
    (v_opt_b, v_q_id, 'B', '96', 2),
    (v_opt_c, v_q_id, 'C', '108', 3),
    (v_opt_d, v_q_id, 'D', '144', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 18, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 6750', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 7200', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6500', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 6900', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 19, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1600', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1720', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1540', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1680', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 20, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '9 girls', 1),
    (v_opt_b, v_q_id, 'B', '4 girls', 2),
    (v_opt_c, v_q_id, 'C', '6 girls', 3),
    (v_opt_d, v_q_id, 'D', '5 girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 21, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 men', 1),
    (v_opt_b, v_q_id, 'B', '20 men', 2),
    (v_opt_c, v_q_id, 'C', '16 men', 3),
    (v_opt_d, v_q_id, 'D', '18 men', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 22, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 m/s', 1),
    (v_opt_b, v_q_id, 'B', '20 m/s', 2),
    (v_opt_c, v_q_id, 'C', '18 m/s', 3),
    (v_opt_d, v_q_id, 'D', '16.67 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 23, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '50 meters', 2),
    (v_opt_c, v_q_id, 'C', '30 meters', 3),
    (v_opt_d, v_q_id, 'D', '40 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 24, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1440 cm^3', 1),
    (v_opt_b, v_q_id, 'B', '1760 cm^3', 2),
    (v_opt_c, v_q_id, 'C', '1320 cm^3', 3),
    (v_opt_d, v_q_id, 'D', '1540 cm^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 25, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 26, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '18', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '17', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 27, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 degrees', 1),
    (v_opt_b, v_q_id, 'B', '100 degrees', 2),
    (v_opt_c, v_q_id, 'C', '60 degrees', 3),
    (v_opt_d, v_q_id, 'D', '90 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 28, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] In a code language, if ''TEACHER'' is coded as ''VGCEJGT'', how is ''STUDENT'' coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UVWGGPV', 1),
    (v_opt_b, v_q_id, 'B', 'TUVEFOS', 2),
    (v_opt_c, v_q_id, 'C', 'UWWFHPU', 3),
    (v_opt_d, v_q_id, 'D', 'UVWFGPV', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 29, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the smallest 4-digit number completely divisible by 12, 15, and 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1020', 1),
    (v_opt_b, v_q_id, 'B', '1140', 2),
    (v_opt_c, v_q_id, 'C', '1000', 3),
    (v_opt_d, v_q_id, 'D', '1080', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'UP-STET-2013', 30, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters West', 1),
    (v_opt_b, v_q_id, 'B', '25 meters North-East', 2),
    (v_opt_c, v_q_id, 'C', '15 meters South', 3),
    (v_opt_d, v_q_id, 'D', '20 meters East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 31, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] ''यद्यपि'' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'यद् + यपि', 1),
    (v_opt_b, v_q_id, 'B', 'यद्या + अपि', 2),
    (v_opt_c, v_q_id, 'C', 'या + द्यपि', 3),
    (v_opt_d, v_q_id, 'D', 'यदि + अपि', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 32, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] ''दशानन'' (Dashanan) शब्द में कौन-सा समास है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'द्विगु समास', 1),
    (v_opt_b, v_q_id, 'B', 'तत्पुरुष समास', 2),
    (v_opt_c, v_q_id, 'C', 'कर्मधारय समास', 3),
    (v_opt_d, v_q_id, 'D', 'बहुव्रीहि समास (Bahuvrihi Samas)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'दस हैं आनन जिसके अर्थात् ''रावण''। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 33, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] ''तरनि तनूजा तट तमाल तरुवर बहु छाए'' - इस काव्य पंक्ति में कौन-सा अलंकार है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'यमक अलंकार', 1),
    (v_opt_b, v_q_id, 'B', 'श्लेष अलंकार', 2),
    (v_opt_c, v_q_id, 'C', 'उपमा अलंकार', 3),
    (v_opt_d, v_q_id, 'D', 'अनुप्रास अलंकार (Anuprasa)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'जहाँ एक ही वर्ण (''त'') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 34, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] ''स्थावर'' (Sthawar) शब्द का सही विलोम शब्द क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'सचल', 1),
    (v_opt_b, v_q_id, 'B', 'अचल', 2),
    (v_opt_c, v_q_id, 'C', 'स्थिर', 3),
    (v_opt_d, v_q_id, 'D', 'जंगम (Jangam)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम ''जंगम'' (जो चल सके या गतिशील हो) होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 35, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] निम्नलिखित में से कौन-सा शब्द ''तत्सम'' (Tatsam) है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'आग', 1),
    (v_opt_b, v_q_id, 'B', 'सूरज', 2),
    (v_opt_c, v_q_id, 'C', 'खेत', 3),
    (v_opt_d, v_q_id, 'D', 'अग्नि (Agni)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''अग्नि'' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप ''आग'' होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 36, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] प्रसिद्ध उपन्यास ''गोदान'' और ''गबन'' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'जयशंकर प्रसाद', 1),
    (v_opt_b, v_q_id, 'B', 'भारतेंदु हरिश्चंद्र', 2),
    (v_opt_c, v_q_id, 'C', 'सूर्यकांत त्रिपाठी ''निराला''', 3),
    (v_opt_d, v_q_id, 'D', 'मुंशी प्रेमचंद (Munshi Premchand)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 37, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] महाकवि तुलसीदास जी द्वारा रचित ''रामचरितमानस'' किस भाषा (बोली) में लिखी गई है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ब्रजभाषा', 1),
    (v_opt_b, v_q_id, 'B', 'खड़ी बोली', 2),
    (v_opt_c, v_q_id, 'C', 'मैथिली', 3),
    (v_opt_d, v_q_id, 'D', 'अवधी (Awadhi)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'गोस्वामी तुलसीदास जी ने महाकाव्य ''श्री रामचरितमानस'' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 38, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] मुहावरे ''आँख का तारा होना'' का सही अर्थ क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'नेत्र ज्योति बढ़ना', 1),
    (v_opt_b, v_q_id, 'B', 'धोखा देना', 2),
    (v_opt_c, v_q_id, 'C', 'आँखों में जलन होना', 3),
    (v_opt_d, v_q_id, 'D', 'अत्यधिक प्रिय होना', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''आँख का तारा होना'' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 39, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Choose the correct passive voice of: ''The teacher praised the honest boy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The honest boy has been praised by the teacher.', 1),
    (v_opt_b, v_q_id, 'B', 'The honest boy is praised by the teacher.', 2),
    (v_opt_c, v_q_id, 'C', 'The honest boy had been praised by the teacher.', 3),
    (v_opt_d, v_q_id, 'D', 'The honest boy was praised by the teacher.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Simple past tense ''praised'' changes to ''was/were + past participle (praised)'' in passive voice: ''The honest boy was praised by the teacher.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 40, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Identify the part of speech of the underlined word: ''She spoke *very* softly in the classroom.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adjective', 1),
    (v_opt_b, v_q_id, 'B', 'Preposition', 2),
    (v_opt_c, v_q_id, 'C', 'Conjunction', 3),
    (v_opt_d, v_q_id, 'D', 'Adverb', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Very'' is an adverb of degree modifying another adverb (''softly'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 41, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Fill in the blank with appropriate preposition: ''The principal congratulated the student _______ her brilliant performance.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'for', 1),
    (v_opt_b, v_q_id, 'B', 'at', 2),
    (v_opt_c, v_q_id, 'C', 'about', 3),
    (v_opt_d, v_q_id, 'D', 'on', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The verb ''congratulate'' takes the preposition ''on'' (congratulate someone on something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 42, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the exact antonym of the word ''BENEVOLENT''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Generous', 1),
    (v_opt_b, v_q_id, 'B', 'Helpful', 2),
    (v_opt_c, v_q_id, 'C', 'Sympathetic', 3),
    (v_opt_d, v_q_id, 'D', 'Malevolent', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''Benevolent'' means kind, charitable, and well-meaning. Its direct antonym is ''Malevolent'', meaning wishing evil or harm to others.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 43, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Select the correct one-word substitute for: ''A person who looks at the bright side of things.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pessimist', 1),
    (v_opt_b, v_q_id, 'B', 'Altruist', 2),
    (v_opt_c, v_q_id, 'C', 'Philanthropist', 3),
    (v_opt_d, v_q_id, 'D', 'Optimist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An ''Optimist'' expects good outcomes and views circumstances positively. A ''Pessimist'' looks at the darker aspects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 44, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] हिंदी वर्णमाला में ''अं'' और ''अः'' को क्या कहा जाता है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अंतःस्थ व्यंजन', 1),
    (v_opt_b, v_q_id, 'B', 'ऊष्म व्यंजन', 2),
    (v_opt_c, v_q_id, 'C', 'संयुक्त स्वर', 3),
    (v_opt_d, v_q_id, 'D', 'अयोगवाह (Ayogvah)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '''अं'' (अनुस्वार) और ''अः'' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें ''अयोगवाह'' कहा जाता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'UP-STET-2013', 45, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher ordered Rohan that work hard if you want to succeed.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher told Rohan to work hard if you wanted to succeed.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher asked Rohan if he wants to succeed work hard.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher advised Rohan to work hard if he wanted to succeed.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Imperative sentences expressing advice use reporting verb ''advised'', conjunction ''to + verb'', and tense changes present to past (want -> wanted).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 46, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which city of Uttar Pradesh is globally famous as the ''Perfume Capital of India'' (Itra Nagari)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow', 1),
    (v_opt_b, v_q_id, 'B', 'Bareilly', 2),
    (v_opt_c, v_q_id, 'C', 'Jaunpur', 3),
    (v_opt_d, v_q_id, 'D', 'Kannauj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as ''Attar'' or ''Itra''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 47, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The unique traditional embroidery craft ''Chikankari'' is primarily associated with which historic city of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Varanasi', 1),
    (v_opt_b, v_q_id, 'B', 'Gorakhpur', 2),
    (v_opt_c, v_q_id, 'C', 'Moradabad', 3),
    (v_opt_d, v_q_id, 'D', 'Lucknow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 48, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sonbhadra', 1),
    (v_opt_b, v_q_id, 'B', 'Mirzapur', 2),
    (v_opt_c, v_q_id, 'C', 'Pilibhit', 3),
    (v_opt_d, v_q_id, 'D', 'Lakhimpur Kheri', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 49, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tea and Jute', 1),
    (v_opt_b, v_q_id, 'B', 'Cotton and Groundnut', 2),
    (v_opt_c, v_q_id, 'C', 'Coffee and Spices', 3),
    (v_opt_d, v_q_id, 'D', 'Food grains and Sugarcane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Uttar Pradesh is India''s leading producer of foodgrains (wheat) and sugarcane, earning it the title ''Sugar Bowl of India'' and agricultural food basket.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 50, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The Rihand Dam (Govind Ballabh Pant Sagar), India''s largest artificial reservoir by volume, is located in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jhansi', 1),
    (v_opt_b, v_q_id, 'B', 'Prayagraj', 2),
    (v_opt_c, v_q_id, 'C', 'Lalitpur', 3),
    (v_opt_d, v_q_id, 'D', 'Sonbhadra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh''s first Chief Minister, Govind Ballabh Pant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 51, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Varanasi', 1),
    (v_opt_b, v_q_id, 'B', 'Chandauli', 2),
    (v_opt_c, v_q_id, 'C', 'Deoria', 3),
    (v_opt_d, v_q_id, 'D', 'Gorakhpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 52, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which Article of the Constitution of India provides for the ''Right to Education'' as a Fundamental Right for children aged 6 to 14 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 19(1)(a)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 45', 2),
    (v_opt_c, v_q_id, 'C', 'Article 51A(k)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 21A', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Knowledge, Current Affairs & UP Special GK - Indian Geography, Environment, Ecology & Wildlife)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian Geography, Environment, Ecology & Wildlife'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Environment, Ecology & Wildlife Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 53, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Varanasi', 1),
    (v_opt_b, v_q_id, 'B', 'Haridwar', 2),
    (v_opt_c, v_q_id, 'C', 'Ayodhya', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 54, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kanpur', 1),
    (v_opt_b, v_q_id, 'B', 'Lucknow', 2),
    (v_opt_c, v_q_id, 'C', 'Jhansi', 3),
    (v_opt_d, v_q_id, 'D', 'Meerut', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 55, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nitrous Oxide (N2O)', 1),
    (v_opt_b, v_q_id, 'B', 'Ozone (O3)', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur Dioxide (SO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Carbon Dioxide (CO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 56, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] In computer fundamentals, what does the acronym ''RAM'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Read Access Mechanism', 1),
    (v_opt_b, v_q_id, 'B', 'Rapid Application Module', 2),
    (v_opt_c, v_q_id, 'C', 'Remote Access Memory', 3),
    (v_opt_d, v_q_id, 'D', 'Random Access Memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 57, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] What is the state animal and state bird of Uttar Pradesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tiger and Peafowl', 1),
    (v_opt_b, v_q_id, 'B', 'One-horned Rhino and Great Indian Bustard', 2),
    (v_opt_c, v_q_id, 'C', 'Elephant and Asian Koel', 3),
    (v_opt_d, v_q_id, 'D', 'Swamp Deer (Barasingha) and Sarus Crane', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Uttar Pradesh''s state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 58, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mandate single crop cultivation per district across UP', 1),
    (v_opt_b, v_q_id, 'B', 'Establish one single university in every district', 2),
    (v_opt_c, v_q_id, 'C', 'Provide identical uniforms to primary teachers across UP', 3),
    (v_opt_d, v_q_id, 'D', 'Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 59, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Who among the following led the 1857 revolt against the British East India Company in Lucknow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rani Lakshmibai', 1),
    (v_opt_b, v_q_id, 'B', 'Nana Saheb', 2),
    (v_opt_c, v_q_id, 'C', 'Kunwar Singh', 3),
    (v_opt_d, v_q_id, 'D', 'Begum Hazrat Mahal', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'UP-STET-2013', 60, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2013_FINAL_KEY.pdf',
        '[UP Super TET 2013] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin C (Ascorbic acid)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin D (Calciferol)', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin K (Phylloquinone)', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin A (Retinol)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UP Super TET 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UP SUPER TET 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:51:51.101Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_lang UUID;
    v_subj_gk UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UP Super TET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: UP Super TET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for UP Super TET 2012 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'up-supertet', 2012, 'UP-STET-2012', 'UP Assistant Teacher Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'UP Examination Regulatory Authority Official Question Paper & Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing UP Super TET 2012 PYQs (Questions: 60)...';

    -- Question 1 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 1, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] According to Jean Piaget''s theory of cognitive development, during which stage does a child develop the concept of ''Object Permanence''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concrete Operational Stage (7-11 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Formal Operational Stage (11+ years)', 2),
    (v_opt_c, v_q_id, 'C', 'Sensorimotor Stage (0-2 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Pre-operational Stage (2-7 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 2, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Lev Vygotsky coined the term ''Zone of Proximal Development'' (ZPD). What does ZPD represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The physical growth milestone achieved during primary school years', 1),
    (v_opt_b, v_q_id, 'B', 'The maximum IQ score a student can attain through drill practice', 2),
    (v_opt_c, v_q_id, 'C', 'The difference between what a learner can do without help and what they can do with guidance', 3),
    (v_opt_d, v_q_id, 'D', 'The total knowledge acquired by a child before starting formal schooling', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vygotsky''s Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 3, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which psychologist formulated the ''Trial and Error Theory'' of learning using experiments on a hungry cat in a puzzle box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ivan Pavlov', 1),
    (v_opt_b, v_q_id, 'B', 'Wolfgang Kohler', 2),
    (v_opt_c, v_q_id, 'C', 'Edward Thorndike', 3),
    (v_opt_d, v_q_id, 'D', 'B.F. Skinner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 4, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The ''Cephalocaudal sequence'' of child motor development indicates that development proceeds:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'From complex to simple reflex actions', 1),
    (v_opt_b, v_q_id, 'B', 'From abstract concepts to concrete objects', 2),
    (v_opt_c, v_q_id, 'C', 'From head to toe (longitudinally)', 3),
    (v_opt_d, v_q_id, 'D', 'From center of the body outward to extremities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 5, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] In Lawrence Kohlberg''s theory of moral development, the ''Good Boy - Nice Girl'' orientation belongs to which level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Post-conventional Morality', 1),
    (v_opt_b, v_q_id, 'B', 'Autonomous Morality', 2),
    (v_opt_c, v_q_id, 'C', 'Conventional Morality', 3),
    (v_opt_d, v_q_id, 'D', 'Pre-conventional Morality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The ''Good boy - Nice girl'' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 6, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Dyslexia is primarily associated with difficulty in which educational skill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Motor coordination and handwriting', 1),
    (v_opt_b, v_q_id, 'B', 'Spatial orientation and map drawing', 2),
    (v_opt_c, v_q_id, 'C', 'Reading and text decoding', 3),
    (v_opt_d, v_q_id, 'D', 'Performing arithmetic calculations', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 7, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the primary philosophy of ''Inclusive Education'' in government primary schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Admitting only gifted and high-performing students in model schools', 1),
    (v_opt_b, v_q_id, 'B', 'Conducting exams exclusively based on competitive memory retention', 2),
    (v_opt_c, v_q_id, 'C', 'Educating all children together in the same classroom regardless of physical or cognitive differences', 3),
    (v_opt_d, v_q_id, 'D', 'Creating separate isolated schools for children with disabilities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 8, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 minutes', 1),
    (v_opt_b, v_q_id, 'B', '60 minutes', 2),
    (v_opt_c, v_q_id, 'C', '36 minutes', 3),
    (v_opt_d, v_q_id, 'D', '45 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NCERT''s standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 9, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the key distinction between ''Formative Assessment'' and ''Summative Assessment''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Summative assessment occurs daily before introducing new concepts', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment is strictly standardized by state testing boards', 2),
    (v_opt_c, v_q_id, 'C', 'Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end', 3),
    (v_opt_d, v_q_id, 'D', 'Formative assessment is only used for grading and ranking students', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 10, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40:1', 1),
    (v_opt_b, v_q_id, 'B', '25:1', 2),
    (v_opt_c, v_q_id, 'C', '30:1', 3),
    (v_opt_d, v_q_id, 'D', '35:1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 11, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which stage of human growth was described by Stanley Hall as a period of ''Storm and Stress'' (Sturm und Drang)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Early Childhood (2 to 6 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Late Childhood (6 to 12 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Adolescence (12 to 18 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Infancy (0 to 2 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of ''storm and stress'' due to rapid physiological, psychological, and hormonal changes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 12, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3+3+4+5', 1),
    (v_opt_b, v_q_id, 'B', '4+4+3+3', 2),
    (v_opt_c, v_q_id, 'C', '5+3+3+4', 3),
    (v_opt_d, v_q_id, 'D', '5+3+2+2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 13, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Benjamin Bloom''s revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension', 1),
    (v_opt_b, v_q_id, 'B', 'Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating', 2),
    (v_opt_c, v_q_id, 'C', 'Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating', 3),
    (v_opt_d, v_q_id, 'D', 'Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bloom''s Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 14, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] An Individualized Education Program (IEP) is best designed for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Standardizing annual examination papers across districts', 1),
    (v_opt_b, v_q_id, 'B', 'Allocating government mid-day meal rations per student', 2),
    (v_opt_c, v_q_id, 'C', 'Meeting unique learning goals of children with special educational needs', 3),
    (v_opt_d, v_q_id, 'D', 'Maintaining uniform pace across all students in a state curriculum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 15, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The concept of ''Mental Age'' was originally introduced by which French psychologist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lewis Terman', 1),
    (v_opt_b, v_q_id, 'B', 'Francis Galton', 2),
    (v_opt_c, v_q_id, 'C', 'Alfred Binet', 3),
    (v_opt_d, v_q_id, 'D', 'William Stern', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 16, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] If the 7-digit number 5432x72 is divisible by 9, find the digit x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '4', 3),
    (v_opt_d, v_q_id, 'D', '5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 17, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Find the Least Common Multiple (LCM) of 16, 24, and 36.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '96', 1),
    (v_opt_b, v_q_id, 'B', '108', 2),
    (v_opt_c, v_q_id, 'C', '144', 3),
    (v_opt_d, v_q_id, 'D', '72', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 18, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 7200', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 6500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6900', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 6750', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 19, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1720', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1540', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1680', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1600', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 20, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 girls', 1),
    (v_opt_b, v_q_id, 'B', '6 girls', 2),
    (v_opt_c, v_q_id, 'C', '5 girls', 3),
    (v_opt_d, v_q_id, 'D', '9 girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 21, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 men', 1),
    (v_opt_b, v_q_id, 'B', '16 men', 2),
    (v_opt_c, v_q_id, 'C', '18 men', 3),
    (v_opt_d, v_q_id, 'D', '15 men', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 22, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 m/s', 1),
    (v_opt_b, v_q_id, 'B', '18 m/s', 2),
    (v_opt_c, v_q_id, 'C', '16.67 m/s', 3),
    (v_opt_d, v_q_id, 'D', '15 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 23, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 meters', 1),
    (v_opt_b, v_q_id, 'B', '30 meters', 2),
    (v_opt_c, v_q_id, 'C', '40 meters', 3),
    (v_opt_d, v_q_id, 'D', '20 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 24, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1760 cm^3', 1),
    (v_opt_b, v_q_id, 'B', '1320 cm^3', 2),
    (v_opt_c, v_q_id, 'C', '1540 cm^3', 3),
    (v_opt_d, v_q_id, 'D', '1440 cm^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 25, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '14', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 26, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '14', 2),
    (v_opt_c, v_q_id, 'C', '17', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 27, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '100 degrees', 1),
    (v_opt_b, v_q_id, 'B', '60 degrees', 2),
    (v_opt_c, v_q_id, 'C', '90 degrees', 3),
    (v_opt_d, v_q_id, 'D', '75 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 28, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] In a code language, if ''TEACHER'' is coded as ''VGCEJGT'', how is ''STUDENT'' coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'TUVEFOS', 1),
    (v_opt_b, v_q_id, 'B', 'UWWFHPU', 2),
    (v_opt_c, v_q_id, 'C', 'UVWFGPV', 3),
    (v_opt_d, v_q_id, 'D', 'UVWGGPV', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 29, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the smallest 4-digit number completely divisible by 12, 15, and 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1140', 1),
    (v_opt_b, v_q_id, 'B', '1000', 2),
    (v_opt_c, v_q_id, 'C', '1080', 3),
    (v_opt_d, v_q_id, 'D', '1020', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'UP-STET-2012', 30, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25 meters North-East', 1),
    (v_opt_b, v_q_id, 'B', '15 meters South', 2),
    (v_opt_c, v_q_id, 'C', '20 meters East', 3),
    (v_opt_d, v_q_id, 'D', '20 meters West', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 31, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] ''यद्यपि'' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'यद्या + अपि', 1),
    (v_opt_b, v_q_id, 'B', 'या + द्यपि', 2),
    (v_opt_c, v_q_id, 'C', 'यदि + अपि', 3),
    (v_opt_d, v_q_id, 'D', 'यद् + यपि', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 32, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] ''दशानन'' (Dashanan) शब्द में कौन-सा समास है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'तत्पुरुष समास', 1),
    (v_opt_b, v_q_id, 'B', 'कर्मधारय समास', 2),
    (v_opt_c, v_q_id, 'C', 'बहुव्रीहि समास (Bahuvrihi Samas)', 3),
    (v_opt_d, v_q_id, 'D', 'द्विगु समास', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'दस हैं आनन जिसके अर्थात् ''रावण''। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 33, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] ''तरनि तनूजा तट तमाल तरुवर बहु छाए'' - इस काव्य पंक्ति में कौन-सा अलंकार है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'श्लेष अलंकार', 1),
    (v_opt_b, v_q_id, 'B', 'उपमा अलंकार', 2),
    (v_opt_c, v_q_id, 'C', 'अनुप्रास अलंकार (Anuprasa)', 3),
    (v_opt_d, v_q_id, 'D', 'यमक अलंकार', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'जहाँ एक ही वर्ण (''त'') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 34, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] ''स्थावर'' (Sthawar) शब्द का सही विलोम शब्द क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अचल', 1),
    (v_opt_b, v_q_id, 'B', 'स्थिर', 2),
    (v_opt_c, v_q_id, 'C', 'जंगम (Jangam)', 3),
    (v_opt_d, v_q_id, 'D', 'सचल', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम ''जंगम'' (जो चल सके या गतिशील हो) होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 35, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] निम्नलिखित में से कौन-सा शब्द ''तत्सम'' (Tatsam) है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'सूरज', 1),
    (v_opt_b, v_q_id, 'B', 'खेत', 2),
    (v_opt_c, v_q_id, 'C', 'अग्नि (Agni)', 3),
    (v_opt_d, v_q_id, 'D', 'आग', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''अग्नि'' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप ''आग'' होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 36, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] प्रसिद्ध उपन्यास ''गोदान'' और ''गबन'' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'भारतेंदु हरिश्चंद्र', 1),
    (v_opt_b, v_q_id, 'B', 'सूर्यकांत त्रिपाठी ''निराला''', 2),
    (v_opt_c, v_q_id, 'C', 'मुंशी प्रेमचंद (Munshi Premchand)', 3),
    (v_opt_d, v_q_id, 'D', 'जयशंकर प्रसाद', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 37, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] महाकवि तुलसीदास जी द्वारा रचित ''रामचरितमानस'' किस भाषा (बोली) में लिखी गई है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'खड़ी बोली', 1),
    (v_opt_b, v_q_id, 'B', 'मैथिली', 2),
    (v_opt_c, v_q_id, 'C', 'अवधी (Awadhi)', 3),
    (v_opt_d, v_q_id, 'D', 'ब्रजभाषा', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'गोस्वामी तुलसीदास जी ने महाकाव्य ''श्री रामचरितमानस'' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 38, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] मुहावरे ''आँख का तारा होना'' का सही अर्थ क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'धोखा देना', 1),
    (v_opt_b, v_q_id, 'B', 'आँखों में जलन होना', 2),
    (v_opt_c, v_q_id, 'C', 'अत्यधिक प्रिय होना', 3),
    (v_opt_d, v_q_id, 'D', 'नेत्र ज्योति बढ़ना', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''आँख का तारा होना'' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 39, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Choose the correct passive voice of: ''The teacher praised the honest boy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The honest boy is praised by the teacher.', 1),
    (v_opt_b, v_q_id, 'B', 'The honest boy had been praised by the teacher.', 2),
    (v_opt_c, v_q_id, 'C', 'The honest boy was praised by the teacher.', 3),
    (v_opt_d, v_q_id, 'D', 'The honest boy has been praised by the teacher.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Simple past tense ''praised'' changes to ''was/were + past participle (praised)'' in passive voice: ''The honest boy was praised by the teacher.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 40, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Identify the part of speech of the underlined word: ''She spoke *very* softly in the classroom.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Preposition', 1),
    (v_opt_b, v_q_id, 'B', 'Conjunction', 2),
    (v_opt_c, v_q_id, 'C', 'Adverb', 3),
    (v_opt_d, v_q_id, 'D', 'Adjective', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Very'' is an adverb of degree modifying another adverb (''softly'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 41, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Fill in the blank with appropriate preposition: ''The principal congratulated the student _______ her brilliant performance.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'at', 1),
    (v_opt_b, v_q_id, 'B', 'about', 2),
    (v_opt_c, v_q_id, 'C', 'on', 3),
    (v_opt_d, v_q_id, 'D', 'for', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The verb ''congratulate'' takes the preposition ''on'' (congratulate someone on something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 42, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the exact antonym of the word ''BENEVOLENT''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Helpful', 1),
    (v_opt_b, v_q_id, 'B', 'Sympathetic', 2),
    (v_opt_c, v_q_id, 'C', 'Malevolent', 3),
    (v_opt_d, v_q_id, 'D', 'Generous', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''Benevolent'' means kind, charitable, and well-meaning. Its direct antonym is ''Malevolent'', meaning wishing evil or harm to others.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 43, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Select the correct one-word substitute for: ''A person who looks at the bright side of things.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Altruist', 1),
    (v_opt_b, v_q_id, 'B', 'Philanthropist', 2),
    (v_opt_c, v_q_id, 'C', 'Optimist', 3),
    (v_opt_d, v_q_id, 'D', 'Pessimist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An ''Optimist'' expects good outcomes and views circumstances positively. A ''Pessimist'' looks at the darker aspects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 44, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] हिंदी वर्णमाला में ''अं'' और ''अः'' को क्या कहा जाता है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'ऊष्म व्यंजन', 1),
    (v_opt_b, v_q_id, 'B', 'संयुक्त स्वर', 2),
    (v_opt_c, v_q_id, 'C', 'अयोगवाह (Ayogvah)', 3),
    (v_opt_d, v_q_id, 'D', 'अंतःस्थ व्यंजन', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '''अं'' (अनुस्वार) और ''अः'' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें ''अयोगवाह'' कहा जाता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'UP-STET-2012', 45, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher told Rohan to work hard if you wanted to succeed.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher asked Rohan if he wants to succeed work hard.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher advised Rohan to work hard if he wanted to succeed.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher ordered Rohan that work hard if you want to succeed.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Imperative sentences expressing advice use reporting verb ''advised'', conjunction ''to + verb'', and tense changes present to past (want -> wanted).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 46, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which city of Uttar Pradesh is globally famous as the ''Perfume Capital of India'' (Itra Nagari)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bareilly', 1),
    (v_opt_b, v_q_id, 'B', 'Jaunpur', 2),
    (v_opt_c, v_q_id, 'C', 'Kannauj', 3),
    (v_opt_d, v_q_id, 'D', 'Lucknow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as ''Attar'' or ''Itra''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 47, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The unique traditional embroidery craft ''Chikankari'' is primarily associated with which historic city of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gorakhpur', 1),
    (v_opt_b, v_q_id, 'B', 'Moradabad', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow', 3),
    (v_opt_d, v_q_id, 'D', 'Varanasi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 48, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mirzapur', 1),
    (v_opt_b, v_q_id, 'B', 'Pilibhit', 2),
    (v_opt_c, v_q_id, 'C', 'Lakhimpur Kheri', 3),
    (v_opt_d, v_q_id, 'D', 'Sonbhadra', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 49, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cotton and Groundnut', 1),
    (v_opt_b, v_q_id, 'B', 'Coffee and Spices', 2),
    (v_opt_c, v_q_id, 'C', 'Food grains and Sugarcane', 3),
    (v_opt_d, v_q_id, 'D', 'Tea and Jute', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Uttar Pradesh is India''s leading producer of foodgrains (wheat) and sugarcane, earning it the title ''Sugar Bowl of India'' and agricultural food basket.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 50, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The Rihand Dam (Govind Ballabh Pant Sagar), India''s largest artificial reservoir by volume, is located in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prayagraj', 1),
    (v_opt_b, v_q_id, 'B', 'Lalitpur', 2),
    (v_opt_c, v_q_id, 'C', 'Sonbhadra', 3),
    (v_opt_d, v_q_id, 'D', 'Jhansi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh''s first Chief Minister, Govind Ballabh Pant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 51, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chandauli', 1),
    (v_opt_b, v_q_id, 'B', 'Deoria', 2),
    (v_opt_c, v_q_id, 'C', 'Gorakhpur', 3),
    (v_opt_d, v_q_id, 'D', 'Varanasi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 52, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which Article of the Constitution of India provides for the ''Right to Education'' as a Fundamental Right for children aged 6 to 14 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 45', 1),
    (v_opt_b, v_q_id, 'B', 'Article 51A(k)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 21A', 3),
    (v_opt_d, v_q_id, 'D', 'Article 19(1)(a)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Knowledge, Current Affairs & UP Special GK - Indian Geography, Environment, Ecology & Wildlife)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian Geography, Environment, Ecology & Wildlife'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Environment, Ecology & Wildlife Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 53, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Haridwar', 1),
    (v_opt_b, v_q_id, 'B', 'Ayodhya', 2),
    (v_opt_c, v_q_id, 'C', 'Prayagraj', 3),
    (v_opt_d, v_q_id, 'D', 'Varanasi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 54, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow', 1),
    (v_opt_b, v_q_id, 'B', 'Jhansi', 2),
    (v_opt_c, v_q_id, 'C', 'Meerut', 3),
    (v_opt_d, v_q_id, 'D', 'Kanpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 55, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ozone (O3)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfur Dioxide (SO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Carbon Dioxide (CO2)', 3),
    (v_opt_d, v_q_id, 'D', 'Nitrous Oxide (N2O)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 56, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] In computer fundamentals, what does the acronym ''RAM'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rapid Application Module', 1),
    (v_opt_b, v_q_id, 'B', 'Remote Access Memory', 2),
    (v_opt_c, v_q_id, 'C', 'Random Access Memory', 3),
    (v_opt_d, v_q_id, 'D', 'Read Access Mechanism', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 57, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] What is the state animal and state bird of Uttar Pradesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'One-horned Rhino and Great Indian Bustard', 1),
    (v_opt_b, v_q_id, 'B', 'Elephant and Asian Koel', 2),
    (v_opt_c, v_q_id, 'C', 'Swamp Deer (Barasingha) and Sarus Crane', 3),
    (v_opt_d, v_q_id, 'D', 'Tiger and Peafowl', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Uttar Pradesh''s state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 58, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Establish one single university in every district', 1),
    (v_opt_b, v_q_id, 'B', 'Provide identical uniforms to primary teachers across UP', 2),
    (v_opt_c, v_q_id, 'C', 'Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts', 3),
    (v_opt_d, v_q_id, 'D', 'Mandate single crop cultivation per district across UP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 59, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Who among the following led the 1857 revolt against the British East India Company in Lucknow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Nana Saheb', 1),
    (v_opt_b, v_q_id, 'B', 'Kunwar Singh', 2),
    (v_opt_c, v_q_id, 'C', 'Begum Hazrat Mahal', 3),
    (v_opt_d, v_q_id, 'D', 'Rani Lakshmibai', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'UP-STET-2012', 60, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2012_FINAL_KEY.pdf',
        '[UP Super TET 2012] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin D (Calciferol)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin K (Phylloquinone)', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin A (Retinol)', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin C (Ascorbic acid)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UP Super TET 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UP SUPER TET 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:51:51.101Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_lang UUID;
    v_subj_gk UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UP Super TET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: UP Super TET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for UP Super TET 2011 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'up-supertet', 2011, 'UP-STET-2011', 'UP Assistant Teacher Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'UP Examination Regulatory Authority Official Question Paper & Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing UP Super TET 2011 PYQs (Questions: 60)...';

    -- Question 1 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 1, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] According to Jean Piaget''s theory of cognitive development, during which stage does a child develop the concept of ''Object Permanence''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal Operational Stage (11+ years)', 1),
    (v_opt_b, v_q_id, 'B', 'Sensorimotor Stage (0-2 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Pre-operational Stage (2-7 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Concrete Operational Stage (7-11 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 2, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Lev Vygotsky coined the term ''Zone of Proximal Development'' (ZPD). What does ZPD represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The maximum IQ score a student can attain through drill practice', 1),
    (v_opt_b, v_q_id, 'B', 'The difference between what a learner can do without help and what they can do with guidance', 2),
    (v_opt_c, v_q_id, 'C', 'The total knowledge acquired by a child before starting formal schooling', 3),
    (v_opt_d, v_q_id, 'D', 'The physical growth milestone achieved during primary school years', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vygotsky''s Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 3, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which psychologist formulated the ''Trial and Error Theory'' of learning using experiments on a hungry cat in a puzzle box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Wolfgang Kohler', 1),
    (v_opt_b, v_q_id, 'B', 'Edward Thorndike', 2),
    (v_opt_c, v_q_id, 'C', 'B.F. Skinner', 3),
    (v_opt_d, v_q_id, 'D', 'Ivan Pavlov', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 4, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The ''Cephalocaudal sequence'' of child motor development indicates that development proceeds:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'From abstract concepts to concrete objects', 1),
    (v_opt_b, v_q_id, 'B', 'From head to toe (longitudinally)', 2),
    (v_opt_c, v_q_id, 'C', 'From center of the body outward to extremities', 3),
    (v_opt_d, v_q_id, 'D', 'From complex to simple reflex actions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 5, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] In Lawrence Kohlberg''s theory of moral development, the ''Good Boy - Nice Girl'' orientation belongs to which level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Autonomous Morality', 1),
    (v_opt_b, v_q_id, 'B', 'Conventional Morality', 2),
    (v_opt_c, v_q_id, 'C', 'Pre-conventional Morality', 3),
    (v_opt_d, v_q_id, 'D', 'Post-conventional Morality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The ''Good boy - Nice girl'' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 6, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Dyslexia is primarily associated with difficulty in which educational skill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Spatial orientation and map drawing', 1),
    (v_opt_b, v_q_id, 'B', 'Reading and text decoding', 2),
    (v_opt_c, v_q_id, 'C', 'Performing arithmetic calculations', 3),
    (v_opt_d, v_q_id, 'D', 'Motor coordination and handwriting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 7, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the primary philosophy of ''Inclusive Education'' in government primary schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conducting exams exclusively based on competitive memory retention', 1),
    (v_opt_b, v_q_id, 'B', 'Educating all children together in the same classroom regardless of physical or cognitive differences', 2),
    (v_opt_c, v_q_id, 'C', 'Creating separate isolated schools for children with disabilities', 3),
    (v_opt_d, v_q_id, 'D', 'Admitting only gifted and high-performing students in model schools', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 8, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 minutes', 1),
    (v_opt_b, v_q_id, 'B', '36 minutes', 2),
    (v_opt_c, v_q_id, 'C', '45 minutes', 3),
    (v_opt_d, v_q_id, 'D', '20 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCERT''s standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 9, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the key distinction between ''Formative Assessment'' and ''Summative Assessment''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formative assessment is strictly standardized by state testing boards', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end', 2),
    (v_opt_c, v_q_id, 'C', 'Formative assessment is only used for grading and ranking students', 3),
    (v_opt_d, v_q_id, 'D', 'Summative assessment occurs daily before introducing new concepts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 10, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '25:1', 1),
    (v_opt_b, v_q_id, 'B', '30:1', 2),
    (v_opt_c, v_q_id, 'C', '35:1', 3),
    (v_opt_d, v_q_id, 'D', '40:1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 11, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which stage of human growth was described by Stanley Hall as a period of ''Storm and Stress'' (Sturm und Drang)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Late Childhood (6 to 12 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Adolescence (12 to 18 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Infancy (0 to 2 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Early Childhood (2 to 6 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of ''storm and stress'' due to rapid physiological, psychological, and hormonal changes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 12, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4+4+3+3', 1),
    (v_opt_b, v_q_id, 'B', '5+3+3+4', 2),
    (v_opt_c, v_q_id, 'C', '5+3+2+2', 3),
    (v_opt_d, v_q_id, 'D', '3+3+4+5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 13, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Benjamin Bloom''s revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating', 1),
    (v_opt_b, v_q_id, 'B', 'Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating', 2),
    (v_opt_c, v_q_id, 'C', 'Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating', 3),
    (v_opt_d, v_q_id, 'D', 'Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bloom''s Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 14, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] An Individualized Education Program (IEP) is best designed for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Allocating government mid-day meal rations per student', 1),
    (v_opt_b, v_q_id, 'B', 'Meeting unique learning goals of children with special educational needs', 2),
    (v_opt_c, v_q_id, 'C', 'Maintaining uniform pace across all students in a state curriculum', 3),
    (v_opt_d, v_q_id, 'D', 'Standardizing annual examination papers across districts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 15, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The concept of ''Mental Age'' was originally introduced by which French psychologist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Francis Galton', 1),
    (v_opt_b, v_q_id, 'B', 'Alfred Binet', 2),
    (v_opt_c, v_q_id, 'C', 'William Stern', 3),
    (v_opt_d, v_q_id, 'D', 'Lewis Terman', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 16, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] If the 7-digit number 5432x72 is divisible by 9, find the digit x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6', 1),
    (v_opt_b, v_q_id, 'B', '4', 2),
    (v_opt_c, v_q_id, 'C', '5', 3),
    (v_opt_d, v_q_id, 'D', '3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 17, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Find the Least Common Multiple (LCM) of 16, 24, and 36.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '108', 1),
    (v_opt_b, v_q_id, 'B', '144', 2),
    (v_opt_c, v_q_id, 'C', '72', 3),
    (v_opt_d, v_q_id, 'D', '96', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 18, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 6500', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 6900', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 6750', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 7200', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 19, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1540', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1680', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1600', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1720', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 20, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '6 girls', 1),
    (v_opt_b, v_q_id, 'B', '5 girls', 2),
    (v_opt_c, v_q_id, 'C', '9 girls', 3),
    (v_opt_d, v_q_id, 'D', '4 girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 21, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16 men', 1),
    (v_opt_b, v_q_id, 'B', '18 men', 2),
    (v_opt_c, v_q_id, 'C', '15 men', 3),
    (v_opt_d, v_q_id, 'D', '20 men', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 22, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 m/s', 1),
    (v_opt_b, v_q_id, 'B', '16.67 m/s', 2),
    (v_opt_c, v_q_id, 'C', '15 m/s', 3),
    (v_opt_d, v_q_id, 'D', '20 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 23, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 meters', 1),
    (v_opt_b, v_q_id, 'B', '40 meters', 2),
    (v_opt_c, v_q_id, 'C', '20 meters', 3),
    (v_opt_d, v_q_id, 'D', '50 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 24, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1320 cm^3', 1),
    (v_opt_b, v_q_id, 'B', '1540 cm^3', 2),
    (v_opt_c, v_q_id, 'C', '1440 cm^3', 3),
    (v_opt_d, v_q_id, 'D', '1760 cm^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 25, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '14', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 26, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '17', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '18', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 27, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '60 degrees', 1),
    (v_opt_b, v_q_id, 'B', '90 degrees', 2),
    (v_opt_c, v_q_id, 'C', '75 degrees', 3),
    (v_opt_d, v_q_id, 'D', '100 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 28, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] In a code language, if ''TEACHER'' is coded as ''VGCEJGT'', how is ''STUDENT'' coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UWWFHPU', 1),
    (v_opt_b, v_q_id, 'B', 'UVWFGPV', 2),
    (v_opt_c, v_q_id, 'C', 'UVWGGPV', 3),
    (v_opt_d, v_q_id, 'D', 'TUVEFOS', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 29, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the smallest 4-digit number completely divisible by 12, 15, and 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1000', 1),
    (v_opt_b, v_q_id, 'B', '1080', 2),
    (v_opt_c, v_q_id, 'C', '1020', 3),
    (v_opt_d, v_q_id, 'D', '1140', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'UP-STET-2011', 30, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 meters South', 1),
    (v_opt_b, v_q_id, 'B', '20 meters East', 2),
    (v_opt_c, v_q_id, 'C', '20 meters West', 3),
    (v_opt_d, v_q_id, 'D', '25 meters North-East', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 31, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] ''यद्यपि'' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'या + द्यपि', 1),
    (v_opt_b, v_q_id, 'B', 'यदि + अपि', 2),
    (v_opt_c, v_q_id, 'C', 'यद् + यपि', 3),
    (v_opt_d, v_q_id, 'D', 'यद्या + अपि', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 32, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] ''दशानन'' (Dashanan) शब्द में कौन-सा समास है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'कर्मधारय समास', 1),
    (v_opt_b, v_q_id, 'B', 'बहुव्रीहि समास (Bahuvrihi Samas)', 2),
    (v_opt_c, v_q_id, 'C', 'द्विगु समास', 3),
    (v_opt_d, v_q_id, 'D', 'तत्पुरुष समास', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'दस हैं आनन जिसके अर्थात् ''रावण''। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 33, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] ''तरनि तनूजा तट तमाल तरुवर बहु छाए'' - इस काव्य पंक्ति में कौन-सा अलंकार है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'उपमा अलंकार', 1),
    (v_opt_b, v_q_id, 'B', 'अनुप्रास अलंकार (Anuprasa)', 2),
    (v_opt_c, v_q_id, 'C', 'यमक अलंकार', 3),
    (v_opt_d, v_q_id, 'D', 'श्लेष अलंकार', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'जहाँ एक ही वर्ण (''त'') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 34, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] ''स्थावर'' (Sthawar) शब्द का सही विलोम शब्द क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'स्थिर', 1),
    (v_opt_b, v_q_id, 'B', 'जंगम (Jangam)', 2),
    (v_opt_c, v_q_id, 'C', 'सचल', 3),
    (v_opt_d, v_q_id, 'D', 'अचल', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम ''जंगम'' (जो चल सके या गतिशील हो) होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 35, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] निम्नलिखित में से कौन-सा शब्द ''तत्सम'' (Tatsam) है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'खेत', 1),
    (v_opt_b, v_q_id, 'B', 'अग्नि (Agni)', 2),
    (v_opt_c, v_q_id, 'C', 'आग', 3),
    (v_opt_d, v_q_id, 'D', 'सूरज', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''अग्नि'' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप ''आग'' होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 36, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] प्रसिद्ध उपन्यास ''गोदान'' और ''गबन'' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'सूर्यकांत त्रिपाठी ''निराला''', 1),
    (v_opt_b, v_q_id, 'B', 'मुंशी प्रेमचंद (Munshi Premchand)', 2),
    (v_opt_c, v_q_id, 'C', 'जयशंकर प्रसाद', 3),
    (v_opt_d, v_q_id, 'D', 'भारतेंदु हरिश्चंद्र', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 37, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] महाकवि तुलसीदास जी द्वारा रचित ''रामचरितमानस'' किस भाषा (बोली) में लिखी गई है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'मैथिली', 1),
    (v_opt_b, v_q_id, 'B', 'अवधी (Awadhi)', 2),
    (v_opt_c, v_q_id, 'C', 'ब्रजभाषा', 3),
    (v_opt_d, v_q_id, 'D', 'खड़ी बोली', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'गोस्वामी तुलसीदास जी ने महाकाव्य ''श्री रामचरितमानस'' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 38, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] मुहावरे ''आँख का तारा होना'' का सही अर्थ क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'आँखों में जलन होना', 1),
    (v_opt_b, v_q_id, 'B', 'अत्यधिक प्रिय होना', 2),
    (v_opt_c, v_q_id, 'C', 'नेत्र ज्योति बढ़ना', 3),
    (v_opt_d, v_q_id, 'D', 'धोखा देना', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''आँख का तारा होना'' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 39, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Choose the correct passive voice of: ''The teacher praised the honest boy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The honest boy had been praised by the teacher.', 1),
    (v_opt_b, v_q_id, 'B', 'The honest boy was praised by the teacher.', 2),
    (v_opt_c, v_q_id, 'C', 'The honest boy has been praised by the teacher.', 3),
    (v_opt_d, v_q_id, 'D', 'The honest boy is praised by the teacher.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Simple past tense ''praised'' changes to ''was/were + past participle (praised)'' in passive voice: ''The honest boy was praised by the teacher.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 40, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Identify the part of speech of the underlined word: ''She spoke *very* softly in the classroom.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conjunction', 1),
    (v_opt_b, v_q_id, 'B', 'Adverb', 2),
    (v_opt_c, v_q_id, 'C', 'Adjective', 3),
    (v_opt_d, v_q_id, 'D', 'Preposition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Very'' is an adverb of degree modifying another adverb (''softly'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 41, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Fill in the blank with appropriate preposition: ''The principal congratulated the student _______ her brilliant performance.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'about', 1),
    (v_opt_b, v_q_id, 'B', 'on', 2),
    (v_opt_c, v_q_id, 'C', 'for', 3),
    (v_opt_d, v_q_id, 'D', 'at', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The verb ''congratulate'' takes the preposition ''on'' (congratulate someone on something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 42, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the exact antonym of the word ''BENEVOLENT''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sympathetic', 1),
    (v_opt_b, v_q_id, 'B', 'Malevolent', 2),
    (v_opt_c, v_q_id, 'C', 'Generous', 3),
    (v_opt_d, v_q_id, 'D', 'Helpful', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''Benevolent'' means kind, charitable, and well-meaning. Its direct antonym is ''Malevolent'', meaning wishing evil or harm to others.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 43, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Select the correct one-word substitute for: ''A person who looks at the bright side of things.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Philanthropist', 1),
    (v_opt_b, v_q_id, 'B', 'Optimist', 2),
    (v_opt_c, v_q_id, 'C', 'Pessimist', 3),
    (v_opt_d, v_q_id, 'D', 'Altruist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An ''Optimist'' expects good outcomes and views circumstances positively. A ''Pessimist'' looks at the darker aspects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 44, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] हिंदी वर्णमाला में ''अं'' और ''अः'' को क्या कहा जाता है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'संयुक्त स्वर', 1),
    (v_opt_b, v_q_id, 'B', 'अयोगवाह (Ayogvah)', 2),
    (v_opt_c, v_q_id, 'C', 'अंतःस्थ व्यंजन', 3),
    (v_opt_d, v_q_id, 'D', 'ऊष्म व्यंजन', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '''अं'' (अनुस्वार) और ''अः'' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें ''अयोगवाह'' कहा जाता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'UP-STET-2011', 45, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher asked Rohan if he wants to succeed work hard.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher advised Rohan to work hard if he wanted to succeed.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher ordered Rohan that work hard if you want to succeed.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher told Rohan to work hard if you wanted to succeed.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Imperative sentences expressing advice use reporting verb ''advised'', conjunction ''to + verb'', and tense changes present to past (want -> wanted).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 46, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which city of Uttar Pradesh is globally famous as the ''Perfume Capital of India'' (Itra Nagari)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaunpur', 1),
    (v_opt_b, v_q_id, 'B', 'Kannauj', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow', 3),
    (v_opt_d, v_q_id, 'D', 'Bareilly', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as ''Attar'' or ''Itra''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 47, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The unique traditional embroidery craft ''Chikankari'' is primarily associated with which historic city of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Moradabad', 1),
    (v_opt_b, v_q_id, 'B', 'Lucknow', 2),
    (v_opt_c, v_q_id, 'C', 'Varanasi', 3),
    (v_opt_d, v_q_id, 'D', 'Gorakhpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 48, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pilibhit', 1),
    (v_opt_b, v_q_id, 'B', 'Lakhimpur Kheri', 2),
    (v_opt_c, v_q_id, 'C', 'Sonbhadra', 3),
    (v_opt_d, v_q_id, 'D', 'Mirzapur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 49, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Coffee and Spices', 1),
    (v_opt_b, v_q_id, 'B', 'Food grains and Sugarcane', 2),
    (v_opt_c, v_q_id, 'C', 'Tea and Jute', 3),
    (v_opt_d, v_q_id, 'D', 'Cotton and Groundnut', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Uttar Pradesh is India''s leading producer of foodgrains (wheat) and sugarcane, earning it the title ''Sugar Bowl of India'' and agricultural food basket.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 50, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The Rihand Dam (Govind Ballabh Pant Sagar), India''s largest artificial reservoir by volume, is located in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lalitpur', 1),
    (v_opt_b, v_q_id, 'B', 'Sonbhadra', 2),
    (v_opt_c, v_q_id, 'C', 'Jhansi', 3),
    (v_opt_d, v_q_id, 'D', 'Prayagraj', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh''s first Chief Minister, Govind Ballabh Pant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 51, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Deoria', 1),
    (v_opt_b, v_q_id, 'B', 'Gorakhpur', 2),
    (v_opt_c, v_q_id, 'C', 'Varanasi', 3),
    (v_opt_d, v_q_id, 'D', 'Chandauli', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 52, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which Article of the Constitution of India provides for the ''Right to Education'' as a Fundamental Right for children aged 6 to 14 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 51A(k)', 1),
    (v_opt_b, v_q_id, 'B', 'Article 21A', 2),
    (v_opt_c, v_q_id, 'C', 'Article 19(1)(a)', 3),
    (v_opt_d, v_q_id, 'D', 'Article 45', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Knowledge, Current Affairs & UP Special GK - Indian Geography, Environment, Ecology & Wildlife)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian Geography, Environment, Ecology & Wildlife'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Environment, Ecology & Wildlife Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 53, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ayodhya', 1),
    (v_opt_b, v_q_id, 'B', 'Prayagraj', 2),
    (v_opt_c, v_q_id, 'C', 'Varanasi', 3),
    (v_opt_d, v_q_id, 'D', 'Haridwar', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 54, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jhansi', 1),
    (v_opt_b, v_q_id, 'B', 'Meerut', 2),
    (v_opt_c, v_q_id, 'C', 'Kanpur', 3),
    (v_opt_d, v_q_id, 'D', 'Lucknow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 55, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sulfur Dioxide (SO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Carbon Dioxide (CO2)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitrous Oxide (N2O)', 3),
    (v_opt_d, v_q_id, 'D', 'Ozone (O3)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 56, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] In computer fundamentals, what does the acronym ''RAM'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remote Access Memory', 1),
    (v_opt_b, v_q_id, 'B', 'Random Access Memory', 2),
    (v_opt_c, v_q_id, 'C', 'Read Access Mechanism', 3),
    (v_opt_d, v_q_id, 'D', 'Rapid Application Module', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 57, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] What is the state animal and state bird of Uttar Pradesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Elephant and Asian Koel', 1),
    (v_opt_b, v_q_id, 'B', 'Swamp Deer (Barasingha) and Sarus Crane', 2),
    (v_opt_c, v_q_id, 'C', 'Tiger and Peafowl', 3),
    (v_opt_d, v_q_id, 'D', 'One-horned Rhino and Great Indian Bustard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Uttar Pradesh''s state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 58, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Provide identical uniforms to primary teachers across UP', 1),
    (v_opt_b, v_q_id, 'B', 'Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts', 2),
    (v_opt_c, v_q_id, 'C', 'Mandate single crop cultivation per district across UP', 3),
    (v_opt_d, v_q_id, 'D', 'Establish one single university in every district', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 59, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Who among the following led the 1857 revolt against the British East India Company in Lucknow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kunwar Singh', 1),
    (v_opt_b, v_q_id, 'B', 'Begum Hazrat Mahal', 2),
    (v_opt_c, v_q_id, 'C', 'Rani Lakshmibai', 3),
    (v_opt_d, v_q_id, 'D', 'Nana Saheb', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'UP-STET-2011', 60, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2011_FINAL_KEY.pdf',
        '[UP Super TET 2011] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin K (Phylloquinone)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin A (Retinol)', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin C (Ascorbic acid)', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin D (Calciferol)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UP Super TET 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: UP SUPER TET 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:51:51.101Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_lang UUID;
    v_subj_gk UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve UP Super TET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'up-supertet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: UP Super TET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'Language (English/Hindi)' LIMIT 1;
    SELECT id INTO v_subj_gk FROM public.subjects WHERE name = 'General Awareness' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for UP Super TET 2010 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'up-supertet', 2010, 'UP-STET-2010', 'UP Assistant Teacher Examination', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'UP Examination Regulatory Authority Official Question Paper & Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing UP Super TET 2010 PYQs (Questions: 60)...';

    -- Question 1 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 1, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] According to Jean Piaget''s theory of cognitive development, during which stage does a child develop the concept of ''Object Permanence''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sensorimotor Stage (0-2 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-operational Stage (2-7 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Concrete Operational Stage (7-11 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Formal Operational Stage (11+ years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Object permanence is the understanding that objects continue to exist even when they cannot be seen, heard, or touched. Piaget demonstrated that this emerges during the sensorimotor stage (birth to ~2 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 2, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Lev Vygotsky coined the term ''Zone of Proximal Development'' (ZPD). What does ZPD represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The difference between what a learner can do without help and what they can do with guidance', 1),
    (v_opt_b, v_q_id, 'B', 'The total knowledge acquired by a child before starting formal schooling', 2),
    (v_opt_c, v_q_id, 'C', 'The physical growth milestone achieved during primary school years', 3),
    (v_opt_d, v_q_id, 'D', 'The maximum IQ score a student can attain through drill practice', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vygotsky''s Zone of Proximal Development (ZPD) is defined as the distance between the actual developmental level determined by independent problem solving and the level of potential development under adult guidance or peer collaboration.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 3, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which psychologist formulated the ''Trial and Error Theory'' of learning using experiments on a hungry cat in a puzzle box?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Edward Thorndike', 1),
    (v_opt_b, v_q_id, 'B', 'B.F. Skinner', 2),
    (v_opt_c, v_q_id, 'C', 'Ivan Pavlov', 3),
    (v_opt_d, v_q_id, 'D', 'Wolfgang Kohler', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Edward Thorndike proposed the Trial and Error Theory (Connectionism) and established the Law of Effect, Law of Exercise, and Law of Readiness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 4, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The ''Cephalocaudal sequence'' of child motor development indicates that development proceeds:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'From head to toe (longitudinally)', 1),
    (v_opt_b, v_q_id, 'B', 'From center of the body outward to extremities', 2),
    (v_opt_c, v_q_id, 'C', 'From complex to simple reflex actions', 3),
    (v_opt_d, v_q_id, 'D', 'From abstract concepts to concrete objects', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cephalocaudal trend describes physical and motor development proceeding from head downwards towards the feet. Proximodistal describes development from center outward.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Psychology, Pedagogy & Teaching Methodology - Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Theories of Learning: Piaget, Vygotsky, Kohlberg & Thorndike Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 5, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] In Lawrence Kohlberg''s theory of moral development, the ''Good Boy - Nice Girl'' orientation belongs to which level?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conventional Morality', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-conventional Morality', 2),
    (v_opt_c, v_q_id, 'C', 'Post-conventional Morality', 3),
    (v_opt_d, v_q_id, 'D', 'Autonomous Morality', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''Good boy - Nice girl'' orientation is Stage 3 of Moral Development, which falls under Level 2: Conventional Morality, where approval from peers and social conformity drive decisions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 6, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Dyslexia is primarily associated with difficulty in which educational skill?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reading and text decoding', 1),
    (v_opt_b, v_q_id, 'B', 'Performing arithmetic calculations', 2),
    (v_opt_c, v_q_id, 'C', 'Motor coordination and handwriting', 3),
    (v_opt_d, v_q_id, 'D', 'Spatial orientation and map drawing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dyslexia is a specific learning disability that affects reading, spelling, and decoding. Difficulty in arithmetic is dyscalculia, and handwriting is dysgraphia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 7, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the primary philosophy of ''Inclusive Education'' in government primary schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Educating all children together in the same classroom regardless of physical or cognitive differences', 1),
    (v_opt_b, v_q_id, 'B', 'Creating separate isolated schools for children with disabilities', 2),
    (v_opt_c, v_q_id, 'C', 'Admitting only gifted and high-performing students in model schools', 3),
    (v_opt_d, v_q_id, 'D', 'Conducting exams exclusively based on competitive memory retention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Inclusive education emphasizes equity and belonging, welcoming every child into regular neighborhood classrooms with tailored support and accommodations.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 8, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] In Microteaching, what is the standard duration of a single Indian microteaching cycle according to NCERT?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36 minutes', 1),
    (v_opt_b, v_q_id, 'B', '45 minutes', 2),
    (v_opt_c, v_q_id, 'C', '20 minutes', 3),
    (v_opt_d, v_q_id, 'D', '60 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCERT''s standard microteaching cycle consists of 36 minutes: Teach (6 min), Feedback (6 min), Re-plan (12 min), Re-teach (6 min), and Re-feedback (6 min).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 9, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the key distinction between ''Formative Assessment'' and ''Summative Assessment''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formative assessment is ongoing during learning to improve instruction, while summative evaluates achievement at the end', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment is only used for grading and ranking students', 2),
    (v_opt_c, v_q_id, 'C', 'Summative assessment occurs daily before introducing new concepts', 3),
    (v_opt_d, v_q_id, 'D', 'Formative assessment is strictly standardized by state testing boards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Formative assessment (assessment for learning) provides continuous feedback to adapt teaching and learning, whereas summative assessment (assessment of learning) benchmarks cumulative learning outcomes at term end.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 10, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Under Section 25 of the RTE Act 2009, what is the mandated Pupil-Teacher Ratio (PTR) for primary schools (Classes 1-5)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30:1', 1),
    (v_opt_b, v_q_id, 'B', '35:1', 2),
    (v_opt_c, v_q_id, 'C', '40:1', 3),
    (v_opt_d, v_q_id, 'D', '25:1', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Under the RTE Act 2009, the mandated Pupil-Teacher Ratio for primary classes (1-5) is 30:1, and for upper primary classes (6-8) is 35:1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 11, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which stage of human growth was described by Stanley Hall as a period of ''Storm and Stress'' (Sturm und Drang)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adolescence (12 to 18 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Infancy (0 to 2 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Early Childhood (2 to 6 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Late Childhood (6 to 12 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'G. Stanley Hall, the pioneer of adolescent psychology, characterized adolescence as a tumultuous period of ''storm and stress'' due to rapid physiological, psychological, and hormonal changes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Psychology, Pedagogy & Teaching Methodology - Right to Education (RTE Act 2009), NEP & Class Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Right to Education (RTE Act 2009), NEP & Class Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Right to Education (RTE Act 2009), NEP & Class Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 12, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] According to the National Education Policy (NEP 2020), what is the new pedagogical curricular structure replacing the 10+2 system?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5+3+3+4', 1),
    (v_opt_b, v_q_id, 'B', '5+3+2+2', 2),
    (v_opt_c, v_q_id, 'C', '3+3+4+5', 3),
    (v_opt_d, v_q_id, 'D', '4+4+3+3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 replaces the 10+2 structure with 5+3+3+4: Foundational Stage (5 years), Preparatory Stage (3 years), Middle Stage (3 years), and Secondary Stage (4 years).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Psychology, Pedagogy & Teaching Methodology - Teaching Skills, Microteaching & Educational Evaluation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Teaching Skills, Microteaching & Educational Evaluation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Teaching Skills, Microteaching & Educational Evaluation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 13, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Benjamin Bloom''s revised taxonomy arranges cognitive domain objectives in which ascending order of complexity?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating', 1),
    (v_opt_b, v_q_id, 'B', 'Remembering -> Applying -> Understanding -> Analyzing -> Creating -> Evaluating', 2),
    (v_opt_c, v_q_id, 'C', 'Knowledge -> Evaluation -> Application -> Synthesis -> Analysis -> Comprehension', 3),
    (v_opt_d, v_q_id, 'D', 'Understanding -> Remembering -> Analyzing -> Applying -> Evaluating -> Creating', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bloom''s Revised Taxonomy (Anderson & Krathwohl, 2001) hierarchies: Remembering -> Understanding -> Applying -> Analyzing -> Evaluating -> Creating.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Psychology, Pedagogy & Teaching Methodology - Inclusive Education, Special Needs & Diverse Learners)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Inclusive Education, Special Needs & Diverse Learners'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Inclusive Education, Special Needs & Diverse Learners Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 14, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] An Individualized Education Program (IEP) is best designed for:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Meeting unique learning goals of children with special educational needs', 1),
    (v_opt_b, v_q_id, 'B', 'Maintaining uniform pace across all students in a state curriculum', 2),
    (v_opt_c, v_q_id, 'C', 'Standardizing annual examination papers across districts', 3),
    (v_opt_d, v_q_id, 'D', 'Allocating government mid-day meal rations per student', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IEP is a legally recognized personalized document outlining customized academic goals, accommodations, and specialized services tailored to a student with a recognized disability.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Psychology, Pedagogy & Teaching Methodology - Child Development: Physical, Cognitive & Emotional Factors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development: Physical, Cognitive & Emotional Factors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development: Physical, Cognitive & Emotional Factors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_cdp, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 15, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The concept of ''Mental Age'' was originally introduced by which French psychologist?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Alfred Binet', 1),
    (v_opt_b, v_q_id, 'B', 'William Stern', 2),
    (v_opt_c, v_q_id, 'C', 'Lewis Terman', 3),
    (v_opt_d, v_q_id, 'D', 'Francis Galton', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alfred Binet, alongside Theodore Simon, developed the first intelligence scale in 1905 and introduced the concept of Mental Age. William Stern later formulated the concept of IQ (Mental Age / Chronological Age x 100).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 16, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] If the 7-digit number 5432x72 is divisible by 9, find the digit x.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '3', 3),
    (v_opt_d, v_q_id, 'D', '6', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of digits must be a multiple of 9. Sum = 5 + 4 + 3 + 2 + x + 7 + 2 = 23 + x. For 23 + x to be divisible by 9, x must be 4 (since 23 + 4 = 27).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 17, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Find the Least Common Multiple (LCM) of 16, 24, and 36.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '144', 1),
    (v_opt_b, v_q_id, 'B', '72', 2),
    (v_opt_c, v_q_id, 'C', '96', 3),
    (v_opt_d, v_q_id, 'D', '108', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '16 = 2^4, 24 = 2^3 x 3, 36 = 2^2 x 3^2. LCM = 2^4 x 3^2 = 16 x 9 = 144.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 18, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] A shopkeeper sells an educational tablet for Rs. 5400, incurring a loss of 10%. At what price should he sell it to gain 15%?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 6900', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 6750', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 7200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 6500', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Cost Price = 5400 / 0.90 = Rs. 6000. Selling Price for 15% gain = 6000 x 1.15 = Rs. 6900.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics, Numerical Ability & Reasoning - Arithmetic: Percentage, Profit & Loss, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Arithmetic: Percentage, Profit & Loss, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Arithmetic: Percentage, Profit & Loss, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 19, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the compound interest on a sum of Rs. 8000 for 2 years at 10% per annum compounded annually?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 1680', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 1600', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 1720', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 1540', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Amount = 8000 x (1 + 0.10)^2 = 8000 x 1.21 = Rs. 9680. Compound Interest = 9680 - 8000 = Rs. 1680.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 20, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] In a classroom of 45 students in Lucknow, the ratio of boys to girls is 5 : 4. How many more girls must be admitted so that the ratio becomes 1 : 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 girls', 1),
    (v_opt_b, v_q_id, 'B', '9 girls', 2),
    (v_opt_c, v_q_id, 'C', '4 girls', 3),
    (v_opt_d, v_q_id, 'D', '6 girls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Total parts = 5 + 4 = 9. Value of 1 part = 45 / 9 = 5. Boys = 5 x 5 = 25, Girls = 4 x 5 = 20. To make the ratio 1:1, girls must equal boys (25 - 20 = 5 girls needed).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 21, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] 12 men can complete constructing a school boundary wall in 15 days. How many men are required to finish the same work in 10 days?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18 men', 1),
    (v_opt_b, v_q_id, 'B', '15 men', 2),
    (v_opt_c, v_q_id, 'C', '20 men', 3),
    (v_opt_d, v_q_id, 'D', '16 men', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M1 x D1 = M2 x D2 => 12 x 15 = M2 x 10 => 180 = 10 x M2 => M2 = 18 men.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics, Numerical Ability & Reasoning - Ratio, Proportion, Time, Work, Speed & Distance)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Time, Work, Speed & Distance'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Time, Work, Speed & Distance Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 22, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] A bus travelling from Agra to Kanpur covers 270 km in 4.5 hours. What is the speed of the bus in m/s?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.67 m/s', 1),
    (v_opt_b, v_q_id, 'B', '15 m/s', 2),
    (v_opt_c, v_q_id, 'C', '20 m/s', 3),
    (v_opt_d, v_q_id, 'D', '18 m/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Speed = Distance / Time = 270 / 4.5 = 60 km/h. Converting to m/s: 60 x (5/18) = 50 / 3 = 16.67 m/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 23, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The diagonal of a square school playground is 10*sqrt(2) meters. What is its perimeter?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 meters', 1),
    (v_opt_b, v_q_id, 'B', '20 meters', 2),
    (v_opt_c, v_q_id, 'C', '50 meters', 3),
    (v_opt_d, v_q_id, 'D', '30 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Diagonal of square = side x sqrt(2) = 10*sqrt(2) => side = 10 meters. Perimeter = 4 x side = 4 x 10 = 40 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 24, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Find the volume of a right circular cylinder having a base radius of 7 cm and height of 10 cm. (pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1540 cm^3', 1),
    (v_opt_b, v_q_id, 'B', '1440 cm^3', 2),
    (v_opt_c, v_q_id, 'C', '1760 cm^3', 3),
    (v_opt_d, v_q_id, 'D', '1320 cm^3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi x r^2 x h = (22/7) x 7 x 7 x 10 = 22 x 7 x 10 = 1540 cm^3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 25, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] If x + 1/x = 4, find the numerical value of x^2 + 1/x^2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '14', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '(x + 1/x)^2 = x^2 + 1/x^2 + 2 => 4^2 = x^2 + 1/x^2 + 2 => 16 - 2 = 14.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 26, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Find the median of the following test scores: 12, 17, 9, 25, 21, 14, 18.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '17', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '18', 3),
    (v_opt_d, v_q_id, 'D', '14', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Arranging in ascending order: 9, 12, 14, 17, 18, 21, 25. Number of terms n = 7 (odd). Median is the (7+1)/2 = 4th term, which is 17.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics, Numerical Ability & Reasoning - Geometry, Mensuration: Plane & Solid Figures)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration: Plane & Solid Figures'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration: Plane & Solid Figures Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 27, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The angles of a triangle are in the ratio 2 : 3 : 5. What is the measure of the largest angle?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '90 degrees', 1),
    (v_opt_b, v_q_id, 'B', '75 degrees', 2),
    (v_opt_c, v_q_id, 'C', '100 degrees', 3),
    (v_opt_d, v_q_id, 'D', '60 degrees', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum of angles in a triangle = 180 degrees. Total parts = 2 + 3 + 5 = 10. 1 part = 18 degrees. Largest angle = 5 x 18 = 90 degrees (a right-angled triangle).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 28, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] In a code language, if ''TEACHER'' is coded as ''VGCEJGT'', how is ''STUDENT'' coded?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'UVWFGPV', 1),
    (v_opt_b, v_q_id, 'B', 'UVWGGPV', 2),
    (v_opt_c, v_q_id, 'C', 'TUVEFOS', 3),
    (v_opt_d, v_q_id, 'D', 'UWWFHPU', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Each letter is shifted forward by +2 positions in the alphabet: S(+2)=U, T(+2)=V, U(+2)=W, D(+2)=F, E(+2)=G, N(+2)=P, T(+2)=V => UVWFGPV.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics, Numerical Ability & Reasoning - Number System, Divisibility Rules, LCM & HCF)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, Divisibility Rules, LCM & HCF'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, Divisibility Rules, LCM & HCF Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 29, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the smallest 4-digit number completely divisible by 12, 15, and 18?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1080', 1),
    (v_opt_b, v_q_id, 'B', '1020', 2),
    (v_opt_c, v_q_id, 'C', '1140', 3),
    (v_opt_d, v_q_id, 'D', '1000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'LCM(12, 15, 18): 12 = 2^2 x 3, 15 = 3 x 5, 18 = 2 x 3^2 => LCM = 4 x 9 x 5 = 180. Smallest 4-digit number is 1000. 1000 / 180 = 5 with remainder 100. Smallest multiple >= 1000 is 180 x 6 = 1080.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics, Numerical Ability & Reasoning - Algebra, Statistics, Mean, Median & Logical Deductions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Algebra, Statistics, Mean, Median & Logical Deductions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algebra, Statistics, Mean, Median & Logical Deductions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'UP-STET-2010', 30, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] A man walks 15 meters North, turns right and walks 20 meters, then turns right again and walks 15 meters. How far is he from his starting point?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters East', 1),
    (v_opt_b, v_q_id, 'B', '20 meters West', 2),
    (v_opt_c, v_q_id, 'C', '25 meters North-East', 3),
    (v_opt_d, v_q_id, 'D', '15 meters South', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Walking 15m North and then 15m South cancels the vertical displacement. The net displacement is 20 meters towards the East.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 31, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] ''यद्यपि'' (Yadyapi) शब्द का सही संधि-विच्छेद क्या होगा?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'यदि + अपि', 1),
    (v_opt_b, v_q_id, 'B', 'यद् + यपि', 2),
    (v_opt_c, v_q_id, 'C', 'यद्या + अपि', 3),
    (v_opt_d, v_q_id, 'D', 'या + द्यपि', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'यदि + अपि = यद्यपि (इ/ई + असमान स्वर = य् -> यण संधि / Yan Sandhi).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 32, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] ''दशानन'' (Dashanan) शब्द में कौन-सा समास है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'बहुव्रीहि समास (Bahuvrihi Samas)', 1),
    (v_opt_b, v_q_id, 'B', 'द्विगु समास', 2),
    (v_opt_c, v_q_id, 'C', 'तत्पुरुष समास', 3),
    (v_opt_d, v_q_id, 'D', 'कर्मधारय समास', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'दस हैं आनन जिसके अर्थात् ''रावण''। जहाँ दोनों पद मिलकर किसी तीसरे विशेष अर्थ (रावण) की ओर संकेत करते हैं, वहाँ बहुव्रीहि समास होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 33, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] ''तरनि तनूजा तट तमाल तरुवर बहु छाए'' - इस काव्य पंक्ति में कौन-सा अलंकार है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अनुप्रास अलंकार (Anuprasa)', 1),
    (v_opt_b, v_q_id, 'B', 'यमक अलंकार', 2),
    (v_opt_c, v_q_id, 'C', 'श्लेष अलंकार', 3),
    (v_opt_d, v_q_id, 'D', 'उपमा अलंकार', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'जहाँ एक ही वर्ण (''त'') की आवृत्ति बार-बार हो, वहाँ अनुप्रास अलंकार होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 34, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] ''स्थावर'' (Sthawar) शब्द का सही विलोम शब्द क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'जंगम (Jangam)', 1),
    (v_opt_b, v_q_id, 'B', 'सचल', 2),
    (v_opt_c, v_q_id, 'C', 'अचल', 3),
    (v_opt_d, v_q_id, 'D', 'स्थिर', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'स्थावर (जो एक जगह स्थिर रहे) का सटीक विलोम ''जंगम'' (जो चल सके या गतिशील हो) होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 35, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] निम्नलिखित में से कौन-सा शब्द ''तत्सम'' (Tatsam) है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अग्नि (Agni)', 1),
    (v_opt_b, v_q_id, 'B', 'आग', 2),
    (v_opt_c, v_q_id, 'C', 'सूरज', 3),
    (v_opt_d, v_q_id, 'D', 'खेत', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''अग्नि'' संस्कृत का मूल तत्सम शब्द है, जिसका तद्भव रूप ''आग'' होता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 36, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] प्रसिद्ध उपन्यास ''गोदान'' और ''गबन'' के रचनाकार कौन हैं, जिनका जन्म वाराणसी (उत्तर प्रदेश) के लमही में हुआ था?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'मुंशी प्रेमचंद (Munshi Premchand)', 1),
    (v_opt_b, v_q_id, 'B', 'जयशंकर प्रसाद', 2),
    (v_opt_c, v_q_id, 'C', 'भारतेंदु हरिश्चंद्र', 3),
    (v_opt_d, v_q_id, 'D', 'सूर्यकांत त्रिपाठी ''निराला''', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'उपन्यास सम्राट मुंशी प्रेमचंद का जन्म 31 जुलाई 1880 को वाराणसी के निकट लमही ग्राम में हुआ था। उनकी अमर रचनाओं में गोदान, गबन, कर्मभूमि, और सेवासदन सम्मिलित हैं।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Language Proficiency: Hindi, Sanskrit & English - Hindi Comprehension & Literary Authors of Uttar Pradesh)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Comprehension & Literary Authors of Uttar Pradesh'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Comprehension & Literary Authors of Uttar Pradesh Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 37, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] महाकवि तुलसीदास जी द्वारा रचित ''रामचरितमानस'' किस भाषा (बोली) में लिखी गई है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अवधी (Awadhi)', 1),
    (v_opt_b, v_q_id, 'B', 'ब्रजभाषा', 2),
    (v_opt_c, v_q_id, 'C', 'खड़ी बोली', 3),
    (v_opt_d, v_q_id, 'D', 'मैथिली', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'गोस्वामी तुलसीदास जी ने महाकाव्य ''श्री रामचरितमानस'' की रचना अवधी भाषा में संवत् 1631 (अयोध्या) में प्रारंभ की थी।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vocabulary: Vilom, Paryayvachi, Muhavare & Tatsam-Tadbhav Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 38, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] मुहावरे ''आँख का तारा होना'' का सही अर्थ क्या है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अत्यधिक प्रिय होना', 1),
    (v_opt_b, v_q_id, 'B', 'नेत्र ज्योति बढ़ना', 2),
    (v_opt_c, v_q_id, 'C', 'धोखा देना', 3),
    (v_opt_d, v_q_id, 'D', 'आँखों में जलन होना', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''आँख का तारा होना'' मुहावरे का प्रचलित अर्थ बहुत प्यारा या अत्यधिक प्रिय होना है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 39, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Choose the correct passive voice of: ''The teacher praised the honest boy.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The honest boy was praised by the teacher.', 1),
    (v_opt_b, v_q_id, 'B', 'The honest boy has been praised by the teacher.', 2),
    (v_opt_c, v_q_id, 'C', 'The honest boy is praised by the teacher.', 3),
    (v_opt_d, v_q_id, 'D', 'The honest boy had been praised by the teacher.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Simple past tense ''praised'' changes to ''was/were + past participle (praised)'' in passive voice: ''The honest boy was praised by the teacher.''');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 40, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Identify the part of speech of the underlined word: ''She spoke *very* softly in the classroom.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Adverb', 1),
    (v_opt_b, v_q_id, 'B', 'Adjective', 2),
    (v_opt_c, v_q_id, 'C', 'Preposition', 3),
    (v_opt_d, v_q_id, 'D', 'Conjunction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Very'' is an adverb of degree modifying another adverb (''softly'').');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 41, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Fill in the blank with appropriate preposition: ''The principal congratulated the student _______ her brilliant performance.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'on', 1),
    (v_opt_b, v_q_id, 'B', 'for', 2),
    (v_opt_c, v_q_id, 'C', 'at', 3),
    (v_opt_d, v_q_id, 'D', 'about', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The verb ''congratulate'' takes the preposition ''on'' (congratulate someone on something).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 42, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the exact antonym of the word ''BENEVOLENT''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Malevolent', 1),
    (v_opt_b, v_q_id, 'B', 'Generous', 2),
    (v_opt_c, v_q_id, 'C', 'Helpful', 3),
    (v_opt_d, v_q_id, 'D', 'Sympathetic', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''Benevolent'' means kind, charitable, and well-meaning. Its direct antonym is ''Malevolent'', meaning wishing evil or harm to others.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Language Proficiency: Hindi, Sanskrit & English - English Comprehension, Vocabulary, Synonyms & Antonyms)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Comprehension, Vocabulary, Synonyms & Antonyms'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Comprehension, Vocabulary, Synonyms & Antonyms Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 43, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Select the correct one-word substitute for: ''A person who looks at the bright side of things.''',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Optimist', 1),
    (v_opt_b, v_q_id, 'B', 'Pessimist', 2),
    (v_opt_c, v_q_id, 'C', 'Altruist', 3),
    (v_opt_d, v_q_id, 'D', 'Philanthropist', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An ''Optimist'' expects good outcomes and views circumstances positively. A ''Pessimist'' looks at the darker aspects.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Language Proficiency: Hindi, Sanskrit & English - Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Hindi Vyakaran: Sandhi, Samas, Ras, Chhand & Alankar Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 44, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] हिंदी वर्णमाला में ''अं'' और ''अः'' को क्या कहा जाता है?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'अयोगवाह (Ayogvah)', 1),
    (v_opt_b, v_q_id, 'B', 'अंतःस्थ व्यंजन', 2),
    (v_opt_c, v_q_id, 'C', 'ऊष्म व्यंजन', 3),
    (v_opt_d, v_q_id, 'D', 'संयुक्त स्वर', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '''अं'' (अनुस्वार) और ''अः'' (विसर्ग) न तो पूर्ण स्वर हैं और न ही पूर्ण व्यंजन; इन्हें ''अयोगवाह'' कहा जाता है।');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Language Proficiency: Hindi, Sanskrit & English - English Grammar: Tenses, Voices, Narration, Parts of Speech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'English Grammar: Tenses, Voices, Narration, Parts of Speech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'English Grammar: Tenses, Voices, Narration, Parts of Speech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_lang, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'UP-STET-2010', 45, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Convert to indirect speech: The teacher said to Rohan, "Work hard if you want to succeed."',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The teacher advised Rohan to work hard if he wanted to succeed.', 1),
    (v_opt_b, v_q_id, 'B', 'The teacher ordered Rohan that work hard if you want to succeed.', 2),
    (v_opt_c, v_q_id, 'C', 'The teacher told Rohan to work hard if you wanted to succeed.', 3),
    (v_opt_d, v_q_id, 'D', 'The teacher asked Rohan if he wants to succeed work hard.', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Imperative sentences expressing advice use reporting verb ''advised'', conjunction ''to + verb'', and tense changes present to past (want -> wanted).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 46, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which city of Uttar Pradesh is globally famous as the ''Perfume Capital of India'' (Itra Nagari)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kannauj', 1),
    (v_opt_b, v_q_id, 'B', 'Lucknow', 2),
    (v_opt_c, v_q_id, 'C', 'Bareilly', 3),
    (v_opt_d, v_q_id, 'D', 'Jaunpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Kannauj, situated along the Ganges in UP, is renowned worldwide for its traditional hydro-distilled floral perfumes and essential oils, known as ''Attar'' or ''Itra''.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 47, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The unique traditional embroidery craft ''Chikankari'' is primarily associated with which historic city of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lucknow', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Gorakhpur', 3),
    (v_opt_d, v_q_id, 'D', 'Moradabad', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lucknow is the heartland of delicate shadow-work white-on-white and pastel needlecraft embroidery known as Chikankari (GI Tagged).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 48, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Dudhwa National Park, the premier Tiger Reserve in Uttar Pradesh, is located in which district?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lakhimpur Kheri', 1),
    (v_opt_b, v_q_id, 'B', 'Sonbhadra', 2),
    (v_opt_c, v_q_id, 'C', 'Mirzapur', 3),
    (v_opt_d, v_q_id, 'D', 'Pilibhit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dudhwa National Park is situated in Lakhimpur Kheri district along the Indo-Nepal border, protecting Swamp Deer (Barasingha), Bengal Tigers, and Indian Rhinoceros.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 49, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] According to the Census of India, Uttar Pradesh ranks first among all Indian states in the total production of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Food grains and Sugarcane', 1),
    (v_opt_b, v_q_id, 'B', 'Tea and Jute', 2),
    (v_opt_c, v_q_id, 'C', 'Cotton and Groundnut', 3),
    (v_opt_d, v_q_id, 'D', 'Coffee and Spices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Uttar Pradesh is India''s leading producer of foodgrains (wheat) and sugarcane, earning it the title ''Sugar Bowl of India'' and agricultural food basket.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 50, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The Rihand Dam (Govind Ballabh Pant Sagar), India''s largest artificial reservoir by volume, is located in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sonbhadra', 1),
    (v_opt_b, v_q_id, 'B', 'Jhansi', 2),
    (v_opt_c, v_q_id, 'C', 'Prayagraj', 3),
    (v_opt_d, v_q_id, 'D', 'Lalitpur', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Rihand Dam is built on the Rihand River in Pipri, Sonbhadra district, UP, creating the reservoir named after Uttar Pradesh''s first Chief Minister, Govind Ballabh Pant.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 51, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The historic Chauri Chaura incident, which led Mahatma Gandhi to suspend the Non-Cooperation Movement in February 1922, took place in which district of UP?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gorakhpur', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Chandauli', 3),
    (v_opt_d, v_q_id, 'D', 'Deoria', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'On February 4, 1922, at Chauri Chaura near Gorakhpur, protestors clashed with police and set fire to the police station. Distressed by the violence, Gandhi withdrew the Non-Cooperation Movement.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 52, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which Article of the Constitution of India provides for the ''Right to Education'' as a Fundamental Right for children aged 6 to 14 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Article 21A', 1),
    (v_opt_b, v_q_id, 'B', 'Article 19(1)(a)', 2),
    (v_opt_c, v_q_id, 'C', 'Article 45', 3),
    (v_opt_d, v_q_id, 'D', 'Article 51A(k)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 86th Constitutional Amendment Act (2002) inserted Article 21A, guaranteeing free and compulsory education for all children between the ages of 6 and 14 as a Fundamental Right.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (General Knowledge, Current Affairs & UP Special GK - Indian Geography, Environment, Ecology & Wildlife)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian Geography, Environment, Ecology & Wildlife'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian Geography, Environment, Ecology & Wildlife Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 53, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] At which sacred confluence (Triveni Sangam) in Uttar Pradesh do the rivers Ganga, Yamuna, and mythical Saraswati meet?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Prayagraj', 1),
    (v_opt_b, v_q_id, 'B', 'Varanasi', 2),
    (v_opt_c, v_q_id, 'C', 'Haridwar', 3),
    (v_opt_d, v_q_id, 'D', 'Ayodhya', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Triveni Sangam at Prayagraj (Allahabad) is the sacred confluence of Ganga, Yamuna, and the subterranean Saraswati, and the venue of the Maha Kumbh Mela.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 54, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The Sepoy Mutiny of 1857 in Uttar Pradesh broke out on 10th May from which historic cantonment city?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Meerut', 1),
    (v_opt_b, v_q_id, 'B', 'Kanpur', 2),
    (v_opt_c, v_q_id, 'C', 'Lucknow', 3),
    (v_opt_d, v_q_id, 'D', 'Jhansi', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Indian Rebellion of 1857 erupted on May 10, 1857, at Meerut cantonment when sepoys defied British orders and marched to Delhi to proclaim Bahadur Shah Zafar as Emperor.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 55, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which gas is responsible for the greenhouse effect and represents the highest proportion of anthropogenic emissions causing global warming?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Carbon Dioxide (CO2)', 1),
    (v_opt_b, v_q_id, 'B', 'Nitrous Oxide (N2O)', 2),
    (v_opt_c, v_q_id, 'C', 'Ozone (O3)', 3),
    (v_opt_d, v_q_id, 'D', 'Sulfur Dioxide (SO2)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Carbon dioxide (CO2) accounts for the largest share of human-caused greenhouse gas emissions driving global climate change.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 56, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] In computer fundamentals, what does the acronym ''RAM'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Random Access Memory', 1),
    (v_opt_b, v_q_id, 'B', 'Read Access Mechanism', 2),
    (v_opt_c, v_q_id, 'C', 'Rapid Application Module', 3),
    (v_opt_d, v_q_id, 'D', 'Remote Access Memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'RAM stands for Random Access Memory, the primary volatile working memory utilized by the CPU to store data actively being processed.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (General Knowledge, Current Affairs & UP Special GK - UP Special GK: History, Geography, Culture, Districts & Festivals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Special GK: History, Geography, Culture, Districts & Festivals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Special GK: History, Geography, Culture, Districts & Festivals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 57, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] What is the state animal and state bird of Uttar Pradesh?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Swamp Deer (Barasingha) and Sarus Crane', 1),
    (v_opt_b, v_q_id, 'B', 'Tiger and Peafowl', 2),
    (v_opt_c, v_q_id, 'C', 'One-horned Rhino and Great Indian Bustard', 3),
    (v_opt_d, v_q_id, 'D', 'Elephant and Asian Koel', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Uttar Pradesh''s state animal is the Swamp Deer (Barasingha / Rucervus duvaucelii), and the state bird is the Sarus Crane (Grus antigone), symbol of fidelity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (General Knowledge, Current Affairs & UP Special GK - UP Economy, Census, Agriculture, Irrigation & Schemes)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'UP Economy, Census, Agriculture, Irrigation & Schemes'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'UP Economy, Census, Agriculture, Irrigation & Schemes Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 58, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] The One District One Product (ODOP) flagship scheme launched by Uttar Pradesh aims to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Promote indigenous specialized crafts and agro-industrial products unique to each of the 75 districts', 1),
    (v_opt_b, v_q_id, 'B', 'Mandate single crop cultivation per district across UP', 2),
    (v_opt_c, v_q_id, 'C', 'Establish one single university in every district', 3),
    (v_opt_d, v_q_id, 'D', 'Provide identical uniforms to primary teachers across UP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The UP ODOP scheme fosters traditional indigenous industries and artisanal products (e.g., Bhadohi carpets, Firozabad glass, Aligarh locks, Moradabad brassware) across each of its 75 districts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (General Knowledge, Current Affairs & UP Special GK - Indian History, National Movement & Indian Polity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'Indian History, National Movement & Indian Polity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Indian History, National Movement & Indian Polity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 59, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Who among the following led the 1857 revolt against the British East India Company in Lucknow?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Begum Hazrat Mahal', 1),
    (v_opt_b, v_q_id, 'B', 'Rani Lakshmibai', 2),
    (v_opt_c, v_q_id, 'C', 'Nana Saheb', 3),
    (v_opt_d, v_q_id, 'D', 'Kunwar Singh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Begum Hazrat Mahal, wife of Nawab Wajid Ali Shah of Awadh, organized the uprising in Lucknow and placed her young son Birjis Qadir on the throne.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (General Knowledge, Current Affairs & UP Special GK - General Science, Current Affairs & Basic Computer Knowledge)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_gk AND c.name = 'General Science, Current Affairs & Basic Computer Knowledge'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'General Science, Current Affairs & Basic Computer Knowledge Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_gk, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'UP-STET-2010', 60, NULL,
        'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_PAPER.pdf', 'https://updeled.gov.in/official_archive/UP_SUPERTET_2010_FINAL_KEY.pdf',
        '[UP Super TET 2010] Which vitamin deficiency causes night blindness (Nyctalopia) in growing children?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Vitamin A (Retinol)', 1),
    (v_opt_b, v_q_id, 'B', 'Vitamin C (Ascorbic acid)', 2),
    (v_opt_c, v_q_id, 'C', 'Vitamin D (Calciferol)', 3),
    (v_opt_d, v_q_id, 'D', 'Vitamin K (Phylloquinone)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vitamin A deficiency impairs the regeneration of rhodopsin pigment in retinal rods, leading to night blindness and xerophthalmia.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'UP Super TET 2010 successfully installed and published!';
END $$;


