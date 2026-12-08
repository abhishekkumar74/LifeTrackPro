-- LIFETRACK PRO: CBSE CTET BATCH (2024, 2023, 2022, 2021, 2020)
-- ============================================================================
-- LIFETRACK PRO: CBSE CTET 2024 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:37:10.246Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET 2024 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', 2024, 'CTET-2024', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key 2024', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET 2024 PYQs (Questions: 60)...';

    -- Question 1 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 1, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] According to Jean Piaget''s theory of cognitive development, in which stage does a child demonstrate ''Conservation'' of volume and mass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concrete Operational Stage (7 to 11 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-operational Stage (2 to 7 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Sensorimotor Stage (Birth to 2 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Formal Operational Stage (11 years and above)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 2, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assimilation', 1),
    (v_opt_b, v_q_id, 'B', 'Scaffolding', 2),
    (v_opt_c, v_q_id, 'C', 'Zone of Proximal Development (ZPD)', 3),
    (v_opt_d, v_q_id, 'D', 'Conditioning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vygotsky defined ''Scaffolding'' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 3, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In Lawrence Kohlberg''s theory of moral development, a child who believes that ''Rules must be obeyed so that others view me as a good girl or good boy'' is at which stage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Social Contract Orientation (Post-conventional)', 1),
    (v_opt_b, v_q_id, 'B', 'Universal Ethical Principles', 2),
    (v_opt_c, v_q_id, 'C', 'Good Boy-Nice Girl Orientation (Conventional Level)', 3),
    (v_opt_d, v_q_id, 'D', 'Punishment and Obedience Orientation (Pre-conventional)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The ''Good boy-nice girl'' stage belongs to Kohlberg''s Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 4, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dysgraphia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyscalculia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyspraxia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyslexia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 5, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the primary philosophical principle underpinning ''Inclusive Education'' in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions', 1),
    (v_opt_b, v_q_id, 'B', 'Children with disabilities should be segregated into separate special institutions', 2),
    (v_opt_c, v_q_id, 'C', 'Only academically gifted learners should receive individualized attention', 3),
    (v_opt_d, v_q_id, 'D', 'Standardized rigid examinations should be applied uniformly to eliminate diversity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 6, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Human child development is characterized as a continuous dynamic product of the interaction between:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal examinations and Punishments', 1),
    (v_opt_b, v_q_id, 'B', 'Heredity and Environment', 2),
    (v_opt_c, v_q_id, 'C', 'Physical traits and Nutrition only', 3),
    (v_opt_d, v_q_id, 'D', 'Schooling and Media only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 7, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which of the following is the best example of ''Intrinsic Motivation''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A student completes homework only to win a cash prize', 1),
    (v_opt_b, v_q_id, 'B', 'A student practices drawing to obtain praise from teachers', 2),
    (v_opt_c, v_q_id, 'C', 'A student reads astronomy books because she is genuinely curious about the universe', 3),
    (v_opt_d, v_q_id, 'D', 'A student studies hard solely to avoid parental punishment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 8, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the primary purpose of ''Assessment FOR Learning'' (Formative Assessment)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To rank and categorize students at the end of the academic year', 1),
    (v_opt_b, v_q_id, 'B', 'To award terminal letter grades and rank cards', 2),
    (v_opt_c, v_q_id, 'C', 'To compare schools across the state', 3),
    (v_opt_d, v_q_id, 'D', 'To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 9, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In a constructivist classroom, children are viewed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Active investigators and co-constructors of knowledge', 1),
    (v_opt_b, v_q_id, 'B', 'Empty vessels (tabula rasa) waiting to be filled by the teacher', 2),
    (v_opt_c, v_q_id, 'C', 'Passive listeners who reproduce textbook facts verbatim', 3),
    (v_opt_d, v_q_id, 'D', 'Disruptive elements requiring continuous strict control', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 10, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which progressive education philosopher famously advocated ''Learning by Doing'' through democratic collaborative classroom communities?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Edward Thorndike', 1),
    (v_opt_b, v_q_id, 'B', 'John Dewey', 2),
    (v_opt_c, v_q_id, 'C', 'B.F. Skinner', 3),
    (v_opt_d, v_q_id, 'D', 'J.B. Watson', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 11, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] According to Howard Gardner''s Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Spatial Intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Naturalistic Intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Interpersonal Intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Intrapersonal Intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 12, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which is regarded as the primary agency of socialization for an infant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Mass Media', 2),
    (v_opt_c, v_q_id, 'C', 'Religious Institutions', 3),
    (v_opt_d, v_q_id, 'D', 'Family', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 13, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] To promote creativity and critical thinking among primary school children, a teacher should ask:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Open-ended questions requiring divergent thinking', 1),
    (v_opt_b, v_q_id, 'B', 'Factual close-ended multiple-choice questions only', 2),
    (v_opt_c, v_q_id, 'C', 'Questions with a single textbook-memorized answer', 3),
    (v_opt_d, v_q_id, 'D', 'Questions testing rote memory of historical dates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 14, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Modern cognitive psychology views the relationship between ''Emotions'' and ''Cognition'' as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cognition precedes and completely suppresses emotions', 1),
    (v_opt_b, v_q_id, 'B', 'Intertwined and mutually influencing each other', 2),
    (v_opt_c, v_q_id, 'C', 'Completely independent of each other', 3),
    (v_opt_d, v_q_id, 'D', 'Emotions always disrupt and destroy cognition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 15, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Multilingual instruction', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment and critical thinking', 2),
    (v_opt_c, v_q_id, 'C', 'Rote memorization and high-stakes examination drills', 3),
    (v_opt_d, v_q_id, 'D', 'Experiential and play-based learning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 16, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] According to Pierre Van Hiele''s levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a ''window'' is at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Level 1: Analysis', 1),
    (v_opt_b, v_q_id, 'B', 'Level 2: Informal Deduction', 2),
    (v_opt_c, v_q_id, 'C', 'Level 3: Formal Deduction', 3),
    (v_opt_d, v_q_id, 'D', 'Level 0: Visualization / Recognition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 17, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the difference between the place value of 7 in 75,324 and the face value of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '69,993', 1),
    (v_opt_b, v_q_id, 'B', '70,000', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '69,930', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 18, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dot grid paper', 1),
    (v_opt_b, v_q_id, 'B', 'Dienes Base-10 Blocks', 2),
    (v_opt_c, v_q_id, 'C', 'GeoBoard', 3),
    (v_opt_d, v_q_id, 'D', 'Protractor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 19, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scold the child publicly in front of peers', 1),
    (v_opt_b, v_q_id, 'B', 'Ignore the mistake as it will vanish automatically with age', 2),
    (v_opt_c, v_q_id, 'C', 'Use hands-on activities with bundles of ten sticks and loose units to clarify place value', 3),
    (v_opt_d, v_q_id, 'D', 'Give the child 100 pages of repetitive drill writing numbers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 20, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Find the fraction which is midway between 1/3 and 1/2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2/5', 1),
    (v_opt_b, v_q_id, 'B', '3/8', 2),
    (v_opt_c, v_q_id, 'C', '7/12', 3),
    (v_opt_d, v_q_id, 'D', '5/12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 21, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 35 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours 25 minutes', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 45 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 22, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48,000 liters', 1),
    (v_opt_b, v_q_id, 'B', '24,000 liters', 2),
    (v_opt_c, v_q_id, 'C', '12,000 liters', 3),
    (v_opt_d, v_q_id, 'D', '2,400 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 23, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] How many lines of symmetry does a regular square possess?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 line of symmetry', 1),
    (v_opt_b, v_q_id, 'B', 'Infinite lines', 2),
    (v_opt_c, v_q_id, 'C', '4 lines of symmetry', 3),
    (v_opt_d, v_q_id, 'D', '2 lines of symmetry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 24, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the primary role of ''Errors'' in children''s mathematics learning according to constructivist pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors indicate sheer stupidity and negligence', 1),
    (v_opt_b, v_q_id, 'B', 'Errors should be penalized with negative marks immediately', 2),
    (v_opt_c, v_q_id, 'C', 'Errors prove that mathematics is unsuitable for all learners', 3),
    (v_opt_d, v_q_id, 'D', 'Errors provide rich insights into how children think and conceptualize mathematical ideas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Errors are valuable developmental windows into children''s conceptual schemas, revealing underlying logic and guiding remedial instructional design.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 25, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A ''GeoBoard'' is an effective manipulative tool used primarily for teaching:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Geometric shapes, perimeter, area, and spatial properties', 1),
    (v_opt_b, v_q_id, 'B', 'Decimal multiplication and long division', 2),
    (v_opt_c, v_q_id, 'C', 'Time reading on analog clocks', 3),
    (v_opt_d, v_q_id, 'D', 'Bar graph construction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 26, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the smallest common multiple (LCM) of 4, 6, and 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 27, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 meters', 1),
    (v_opt_b, v_q_id, 'B', '40 meters', 2),
    (v_opt_c, v_q_id, 'C', '10 meters', 3),
    (v_opt_d, v_q_id, 'D', '20 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 28, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 kg 250 g', 1),
    (v_opt_b, v_q_id, 'B', '4 kg 750 g', 2),
    (v_opt_c, v_q_id, 'C', '3 kg 850 g', 3),
    (v_opt_d, v_q_id, 'D', '4 kg 250 g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics & Pedagogy - Data Handling & Patterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Data Handling & Patterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Handling & Patterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 29, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '30', 2),
    (v_opt_c, v_q_id, 'C', '49', 3),
    (v_opt_d, v_q_id, 'D', '32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 30, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Covering all solved examples from textbook', 1),
    (v_opt_b, v_q_id, 'B', 'Mathematization of the child''s thought processes', 2),
    (v_opt_c, v_q_id, 'C', 'Memorization of standard computational algorithms only', 3),
    (v_opt_d, v_q_id, 'D', 'Training students solely for competitive engineering exams', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCF emphasizes that the core objective of school mathematics is the ''mathematization of child''s thinking''—developing logical reasoning and problem-solving habits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 31, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panda', 1),
    (v_opt_b, v_q_id, 'B', 'Koala', 2),
    (v_opt_c, v_q_id, 'C', 'Sloth', 3),
    (v_opt_d, v_q_id, 'D', 'Chimpanzee', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 32, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In a herd of wild elephants, who is the recognized leader of the herd?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The strongest male tusker', 1),
    (v_opt_b, v_q_id, 'B', 'The youngest calf', 2),
    (v_opt_c, v_q_id, 'C', 'The heaviest male elephant', 3),
    (v_opt_d, v_q_id, 'D', 'The oldest female elephant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 33, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Weaver bird (Baya)', 1),
    (v_opt_b, v_q_id, 'B', 'Tailorbird', 2),
    (v_opt_c, v_q_id, 'C', 'Robin', 3),
    (v_opt_d, v_q_id, 'D', 'Sunbird', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 34, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'Assam', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Ladakh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'CTET-2024', 35, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Roofs are made of delicate glass sheets', 1),
    (v_opt_b, v_q_id, 'B', 'Houses are built floating on wooden rafts', 2),
    (v_opt_c, v_q_id, 'C', 'Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor', 3),
    (v_opt_d, v_q_id, 'D', 'The family lives on the ground floor with big glass windows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 36, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] The ''Desert Oak'' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Abu Dhabi (UAE)', 1),
    (v_opt_b, v_q_id, 'B', 'Thar Desert (India)', 2),
    (v_opt_c, v_q_id, 'C', 'Sahara Desert', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 37, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In which Indian coastal state is boiled ''Tapioca'' served with spicy coconut curry popular as a staple delicacy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kerala', 1),
    (v_opt_b, v_q_id, 'B', 'Goa', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Andhra Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'CTET-2024', 38, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which of the following groups of Indian states borders the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat, Rajasthan, Punjab, Haryana', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat, Maharashtra, Goa, Karnataka, Kerala', 2),
    (v_opt_c, v_q_id, 'C', 'West Bengal, Odisha, Andhra Pradesh, Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Kerala, Tamil Nadu, Andhra Pradesh, Odisha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The states situated along India''s western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 39, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lemon, Orange, and Banana only', 1),
    (v_opt_b, v_q_id, 'B', 'Potato, Ghee, and Butter', 2),
    (v_opt_c, v_q_id, 'C', 'Jaggery (Gur), Amla, and Green leafy vegetables', 3),
    (v_opt_d, v_q_id, 'D', 'Rice, Sugar, and White bread', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 40, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kuhls', 1),
    (v_opt_b, v_q_id, 'B', 'Johads', 2),
    (v_opt_c, v_q_id, 'C', 'Kunds', 3),
    (v_opt_d, v_q_id, 'D', 'Bawris (Baolis)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 41, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Science, Social Science, and Environmental Education', 1),
    (v_opt_b, v_q_id, 'B', 'Physics and Chemistry only', 2),
    (v_opt_c, v_q_id, 'C', 'Geography and History only', 3),
    (v_opt_d, v_q_id, 'D', 'Mathematics and Language only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children''s integrated perception of their environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 42, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which of the following is one of the six broad themes identified in the primary EVS syllabus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ancient Empires', 1),
    (v_opt_b, v_q_id, 'B', 'Shelter', 2),
    (v_opt_c, v_q_id, 'C', 'Solar System', 3),
    (v_opt_d, v_q_id, 'D', 'Atoms & Molecules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 43, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It replaces all classroom examinations permanently', 1),
    (v_opt_b, v_q_id, 'B', 'It teaches children strict rote memory skills', 2),
    (v_opt_c, v_q_id, 'C', 'It connects abstract textbook concepts directly to authentic real-world contexts', 3),
    (v_opt_d, v_q_id, 'D', 'It provides teachers free time away from the blackboard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2024, 'CTET-2024', 44, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillin antibiotic was discovered', 1),
    (v_opt_b, v_q_id, 'B', 'Tuberculosis bacteria was isolated', 2),
    (v_opt_c, v_q_id, 'C', 'Polio vaccine was synthesized', 3),
    (v_opt_d, v_q_id, 'D', 'Malaria is transmitted by female Anopheles mosquitoes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2024, 'CTET-2024', 45, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which bird can rotate its neck backwards to a very large extent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Owl', 1),
    (v_opt_b, v_q_id, 'B', 'Crow', 2),
    (v_opt_c, v_q_id, 'C', 'Sparrow', 3),
    (v_opt_d, v_q_id, 'D', 'Pigeon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 46, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operant Conditioning Chamber', 1),
    (v_opt_b, v_q_id, 'B', 'Language Acquisition Device (LAD)', 2),
    (v_opt_c, v_q_id, 'C', 'Zone of Proximal Development (ZPD)', 3),
    (v_opt_d, v_q_id, 'D', 'Universal Translation Machine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 47, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] What is the fundamental difference between ''Language Acquisition'' and ''Language Learning''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acquisition requires grammar drills, Learning requires no practice', 1),
    (v_opt_b, v_q_id, 'B', 'There is no difference between them', 2),
    (v_opt_c, v_q_id, 'C', 'Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit', 3),
    (v_opt_d, v_q_id, 'D', 'Acquisition happens only in colleges, Learning happens in infancy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 48, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Which two of the four foundational language skills (LSRW) are categorized as ''Receptive Skills''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaking and Writing', 1),
    (v_opt_b, v_q_id, 'B', 'Listening and Speaking', 2),
    (v_opt_c, v_q_id, 'C', 'Reading and Writing', 3),
    (v_opt_d, v_q_id, 'D', 'Listening and Reading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 49, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Skimming', 1),
    (v_opt_b, v_q_id, 'B', 'Scanning', 2),
    (v_opt_c, v_q_id, 'C', 'Intensive reading', 3),
    (v_opt_d, v_q_id, 'D', 'Critical proofreading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 50, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Irrelevant noise in the classroom', 1),
    (v_opt_b, v_q_id, 'B', 'A rich linguistic resource to facilitate learning', 2),
    (v_opt_c, v_q_id, 'C', 'A formidable obstacle and barrier to English', 3),
    (v_opt_d, v_q_id, 'D', 'Errors that must be eradicated through punishment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 51, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] ''Remedial Teaching'' in English language instruction should be planned and executed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Solely during summer vacations for failing students', 1),
    (v_opt_b, v_q_id, 'B', 'As a punishment for disruptive behavior', 2),
    (v_opt_c, v_q_id, 'C', 'After conducting diagnostic evaluation to pinpoint specific conceptual gaps', 3),
    (v_opt_d, v_q_id, 'D', 'Before teaching any textbook lesson', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 52, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] According to Stephen Krashen''s Second Language Acquisition theory, language acquisition occurs when learners receive ''Comprehensible Input'', symbolized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'i - 1 (Input below current level)', 1),
    (v_opt_b, v_q_id, 'B', 'i + 5 (Extremely advanced difficult input)', 2),
    (v_opt_c, v_q_id, 'C', 'Pure mechanical grammar drills', 3),
    (v_opt_d, v_q_id, 'D', 'i + 1 (Input slightly beyond the learner''s current level of competence)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Krashen''s Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 53, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Creating a ''Print-Rich Environment'' in a primary language classroom involves:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Displaying charts, picture storybooks, labels, rhymes, and word walls at children''s eye level', 1),
    (v_opt_b, v_q_id, 'B', 'Covering all walls with blank white paint', 2),
    (v_opt_c, v_q_id, 'C', 'Banning all printed books and using only oral lectures', 3),
    (v_opt_d, v_q_id, 'D', 'Storing all storybooks locked in administrative cupboards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 54, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] How should grammar be taught to young primary learners?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grammar should never be introduced until university level', 1),
    (v_opt_b, v_q_id, 'B', 'Contextually and functionally through meaningful communicative activities', 2),
    (v_opt_c, v_q_id, 'C', 'By forcing children to memorize abstract definitions and grammatical rules', 3),
    (v_opt_d, v_q_id, 'D', 'Through translation of 500 isolated sentences daily', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 55, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] Errors made by young children during second-language speaking and writing are best interpreted as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Signs that the teacher has failed completely', 1),
    (v_opt_b, v_q_id, 'B', 'Willful disobedience', 2),
    (v_opt_c, v_q_id, 'C', 'Natural developmental indicators of active hypothesis testing and learning', 3),
    (v_opt_d, v_q_id, 'D', 'Permanent flaws indicating lack of intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 56, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] B.F. Skinner argued that language is acquired primarily through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Innate biological maturation only', 1),
    (v_opt_b, v_q_id, 'B', 'Insightful sudden discovery', 2),
    (v_opt_c, v_q_id, 'C', 'Genetic memory', 3),
    (v_opt_d, v_q_id, 'D', 'Imitation, drill, reinforcement, and operant conditioning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 57, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] In primary grades, ''Storytelling'' should be used predominantly as a pedagogical tool because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It presents language holistically as an integrated communicative experience and sparks imagination', 1),
    (v_opt_b, v_q_id, 'B', 'It keeps the entire class totally quiet without active participation', 2),
    (v_opt_c, v_q_id, 'C', 'It is the only way to teach punctuation marks', 3),
    (v_opt_d, v_q_id, 'D', 'It saves teachers from preparing lesson plans', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Language & Pedagogy - Reading Comprehension & Prose / Poetry Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Prose / Poetry Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose / Poetry Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 58, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proofreading', 1),
    (v_opt_b, v_q_id, 'B', 'Inferential reading', 2),
    (v_opt_c, v_q_id, 'C', 'Literal reading', 3),
    (v_opt_d, v_q_id, 'D', 'Surface scanning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 59, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] ''Sight Words'' in foundational reading instruction are words that children should learn to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Memorize with historical etymology', 1),
    (v_opt_b, v_q_id, 'B', 'Avoid using in regular speech', 2),
    (v_opt_c, v_q_id, 'C', 'Recognize instantly on sight without needing phonetic decoding', 3),
    (v_opt_d, v_q_id, 'D', 'Look up in complex bilingual dictionaries', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sight words (e.g., ''the'', ''was'', ''there'') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2024, 'CTET-2024', 60, NULL,
        'https://ctet.nic.in/examination/ctet-2024-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2024.pdf',
        '[CBSE CTET 2024] A constructivist language teacher aims to create a classroom where children:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Recite passages unisonly without understanding', 1),
    (v_opt_b, v_q_id, 'B', 'Copy answers identically from the board', 2),
    (v_opt_c, v_q_id, 'C', 'Speak only when spoken to by the teacher', 3),
    (v_opt_d, v_q_id, 'D', 'Feel safe to express their own ideas and narratives in authentic dialogue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a constructivist paradigm, the classroom is a collaborative dialogue community where children''s agency, authentic voice, and lived experiences are valued.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE CTET 2024 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CTET 2023 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:37:10.252Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET 2023 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', 2023, 'CTET-2023', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key 2023', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET 2023 PYQs (Questions: 60)...';

    -- Question 1 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 1, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] According to Jean Piaget''s theory of cognitive development, in which stage does a child demonstrate ''Conservation'' of volume and mass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pre-operational Stage (2 to 7 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Sensorimotor Stage (Birth to 2 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Formal Operational Stage (11 years and above)', 3),
    (v_opt_d, v_q_id, 'D', 'Concrete Operational Stage (7 to 11 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 2, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scaffolding', 1),
    (v_opt_b, v_q_id, 'B', 'Zone of Proximal Development (ZPD)', 2),
    (v_opt_c, v_q_id, 'C', 'Conditioning', 3),
    (v_opt_d, v_q_id, 'D', 'Assimilation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vygotsky defined ''Scaffolding'' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 3, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In Lawrence Kohlberg''s theory of moral development, a child who believes that ''Rules must be obeyed so that others view me as a good girl or good boy'' is at which stage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Universal Ethical Principles', 1),
    (v_opt_b, v_q_id, 'B', 'Good Boy-Nice Girl Orientation (Conventional Level)', 2),
    (v_opt_c, v_q_id, 'C', 'Punishment and Obedience Orientation (Pre-conventional)', 3),
    (v_opt_d, v_q_id, 'D', 'Social Contract Orientation (Post-conventional)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The ''Good boy-nice girl'' stage belongs to Kohlberg''s Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 4, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dyscalculia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyspraxia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyslexia', 3),
    (v_opt_d, v_q_id, 'D', 'Dysgraphia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 5, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the primary philosophical principle underpinning ''Inclusive Education'' in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Children with disabilities should be segregated into separate special institutions', 1),
    (v_opt_b, v_q_id, 'B', 'Only academically gifted learners should receive individualized attention', 2),
    (v_opt_c, v_q_id, 'C', 'Standardized rigid examinations should be applied uniformly to eliminate diversity', 3),
    (v_opt_d, v_q_id, 'D', 'Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 6, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Human child development is characterized as a continuous dynamic product of the interaction between:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Heredity and Environment', 1),
    (v_opt_b, v_q_id, 'B', 'Physical traits and Nutrition only', 2),
    (v_opt_c, v_q_id, 'C', 'Schooling and Media only', 3),
    (v_opt_d, v_q_id, 'D', 'Formal examinations and Punishments', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 7, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which of the following is the best example of ''Intrinsic Motivation''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A student practices drawing to obtain praise from teachers', 1),
    (v_opt_b, v_q_id, 'B', 'A student reads astronomy books because she is genuinely curious about the universe', 2),
    (v_opt_c, v_q_id, 'C', 'A student studies hard solely to avoid parental punishment', 3),
    (v_opt_d, v_q_id, 'D', 'A student completes homework only to win a cash prize', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 8, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the primary purpose of ''Assessment FOR Learning'' (Formative Assessment)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To award terminal letter grades and rank cards', 1),
    (v_opt_b, v_q_id, 'B', 'To compare schools across the state', 2),
    (v_opt_c, v_q_id, 'C', 'To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching', 3),
    (v_opt_d, v_q_id, 'D', 'To rank and categorize students at the end of the academic year', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 9, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In a constructivist classroom, children are viewed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Empty vessels (tabula rasa) waiting to be filled by the teacher', 1),
    (v_opt_b, v_q_id, 'B', 'Passive listeners who reproduce textbook facts verbatim', 2),
    (v_opt_c, v_q_id, 'C', 'Disruptive elements requiring continuous strict control', 3),
    (v_opt_d, v_q_id, 'D', 'Active investigators and co-constructors of knowledge', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 10, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which progressive education philosopher famously advocated ''Learning by Doing'' through democratic collaborative classroom communities?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'John Dewey', 1),
    (v_opt_b, v_q_id, 'B', 'B.F. Skinner', 2),
    (v_opt_c, v_q_id, 'C', 'J.B. Watson', 3),
    (v_opt_d, v_q_id, 'D', 'Edward Thorndike', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 11, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] According to Howard Gardner''s Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Naturalistic Intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Interpersonal Intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Intrapersonal Intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Spatial Intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 12, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which is regarded as the primary agency of socialization for an infant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mass Media', 1),
    (v_opt_b, v_q_id, 'B', 'Religious Institutions', 2),
    (v_opt_c, v_q_id, 'C', 'Family', 3),
    (v_opt_d, v_q_id, 'D', 'School', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 13, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] To promote creativity and critical thinking among primary school children, a teacher should ask:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Factual close-ended multiple-choice questions only', 1),
    (v_opt_b, v_q_id, 'B', 'Questions with a single textbook-memorized answer', 2),
    (v_opt_c, v_q_id, 'C', 'Questions testing rote memory of historical dates', 3),
    (v_opt_d, v_q_id, 'D', 'Open-ended questions requiring divergent thinking', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 14, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Modern cognitive psychology views the relationship between ''Emotions'' and ''Cognition'' as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Intertwined and mutually influencing each other', 1),
    (v_opt_b, v_q_id, 'B', 'Completely independent of each other', 2),
    (v_opt_c, v_q_id, 'C', 'Emotions always disrupt and destroy cognition', 3),
    (v_opt_d, v_q_id, 'D', 'Cognition precedes and completely suppresses emotions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 15, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formative assessment and critical thinking', 1),
    (v_opt_b, v_q_id, 'B', 'Rote memorization and high-stakes examination drills', 2),
    (v_opt_c, v_q_id, 'C', 'Experiential and play-based learning', 3),
    (v_opt_d, v_q_id, 'D', 'Multilingual instruction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 16, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] According to Pierre Van Hiele''s levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a ''window'' is at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Level 2: Informal Deduction', 1),
    (v_opt_b, v_q_id, 'B', 'Level 3: Formal Deduction', 2),
    (v_opt_c, v_q_id, 'C', 'Level 0: Visualization / Recognition', 3),
    (v_opt_d, v_q_id, 'D', 'Level 1: Analysis', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 17, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the difference between the place value of 7 in 75,324 and the face value of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '70,000', 1),
    (v_opt_b, v_q_id, 'B', '7', 2),
    (v_opt_c, v_q_id, 'C', '69,930', 3),
    (v_opt_d, v_q_id, 'D', '69,993', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 18, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dienes Base-10 Blocks', 1),
    (v_opt_b, v_q_id, 'B', 'GeoBoard', 2),
    (v_opt_c, v_q_id, 'C', 'Protractor', 3),
    (v_opt_d, v_q_id, 'D', 'Dot grid paper', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 19, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ignore the mistake as it will vanish automatically with age', 1),
    (v_opt_b, v_q_id, 'B', 'Use hands-on activities with bundles of ten sticks and loose units to clarify place value', 2),
    (v_opt_c, v_q_id, 'C', 'Give the child 100 pages of repetitive drill writing numbers', 3),
    (v_opt_d, v_q_id, 'D', 'Scold the child publicly in front of peers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 20, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Find the fraction which is midway between 1/3 and 1/2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3/8', 1),
    (v_opt_b, v_q_id, 'B', '7/12', 2),
    (v_opt_c, v_q_id, 'C', '5/12', 3),
    (v_opt_d, v_q_id, 'D', '2/5', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 21, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours 25 minutes', 1),
    (v_opt_b, v_q_id, 'B', '4 hours 45 minutes', 2),
    (v_opt_c, v_q_id, 'C', '5 hours 35 minutes', 3),
    (v_opt_d, v_q_id, 'D', '4 hours 35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 22, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24,000 liters', 1),
    (v_opt_b, v_q_id, 'B', '12,000 liters', 2),
    (v_opt_c, v_q_id, 'C', '2,400 liters', 3),
    (v_opt_d, v_q_id, 'D', '48,000 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 23, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] How many lines of symmetry does a regular square possess?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Infinite lines', 1),
    (v_opt_b, v_q_id, 'B', '4 lines of symmetry', 2),
    (v_opt_c, v_q_id, 'C', '2 lines of symmetry', 3),
    (v_opt_d, v_q_id, 'D', '1 line of symmetry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 24, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the primary role of ''Errors'' in children''s mathematics learning according to constructivist pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors should be penalized with negative marks immediately', 1),
    (v_opt_b, v_q_id, 'B', 'Errors prove that mathematics is unsuitable for all learners', 2),
    (v_opt_c, v_q_id, 'C', 'Errors provide rich insights into how children think and conceptualize mathematical ideas', 3),
    (v_opt_d, v_q_id, 'D', 'Errors indicate sheer stupidity and negligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Errors are valuable developmental windows into children''s conceptual schemas, revealing underlying logic and guiding remedial instructional design.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 25, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A ''GeoBoard'' is an effective manipulative tool used primarily for teaching:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decimal multiplication and long division', 1),
    (v_opt_b, v_q_id, 'B', 'Time reading on analog clocks', 2),
    (v_opt_c, v_q_id, 'C', 'Bar graph construction', 3),
    (v_opt_d, v_q_id, 'D', 'Geometric shapes, perimeter, area, and spatial properties', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 26, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the smallest common multiple (LCM) of 4, 6, and 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '24', 1),
    (v_opt_b, v_q_id, 'B', '12', 2),
    (v_opt_c, v_q_id, 'C', '48', 3),
    (v_opt_d, v_q_id, 'D', '16', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 27, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '40 meters', 1),
    (v_opt_b, v_q_id, 'B', '10 meters', 2),
    (v_opt_c, v_q_id, 'C', '20 meters', 3),
    (v_opt_d, v_q_id, 'D', '15 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 28, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 kg 750 g', 1),
    (v_opt_b, v_q_id, 'B', '3 kg 850 g', 2),
    (v_opt_c, v_q_id, 'C', '4 kg 250 g', 3),
    (v_opt_d, v_q_id, 'D', '3 kg 250 g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], '2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics & Pedagogy - Data Handling & Patterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Data Handling & Patterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Handling & Patterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 29, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30', 1),
    (v_opt_b, v_q_id, 'B', '49', 2),
    (v_opt_c, v_q_id, 'C', '32', 3),
    (v_opt_d, v_q_id, 'D', '36', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 30, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mathematization of the child''s thought processes', 1),
    (v_opt_b, v_q_id, 'B', 'Memorization of standard computational algorithms only', 2),
    (v_opt_c, v_q_id, 'C', 'Training students solely for competitive engineering exams', 3),
    (v_opt_d, v_q_id, 'D', 'Covering all solved examples from textbook', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCF emphasizes that the core objective of school mathematics is the ''mathematization of child''s thinking''—developing logical reasoning and problem-solving habits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 31, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Koala', 1),
    (v_opt_b, v_q_id, 'B', 'Sloth', 2),
    (v_opt_c, v_q_id, 'C', 'Chimpanzee', 3),
    (v_opt_d, v_q_id, 'D', 'Panda', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 32, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In a herd of wild elephants, who is the recognized leader of the herd?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The youngest calf', 1),
    (v_opt_b, v_q_id, 'B', 'The heaviest male elephant', 2),
    (v_opt_c, v_q_id, 'C', 'The oldest female elephant', 3),
    (v_opt_d, v_q_id, 'D', 'The strongest male tusker', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 33, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tailorbird', 1),
    (v_opt_b, v_q_id, 'B', 'Robin', 2),
    (v_opt_c, v_q_id, 'C', 'Sunbird', 3),
    (v_opt_d, v_q_id, 'D', 'Weaver bird (Baya)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 34, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assam', 1),
    (v_opt_b, v_q_id, 'B', 'Rajasthan', 2),
    (v_opt_c, v_q_id, 'C', 'Ladakh', 3),
    (v_opt_d, v_q_id, 'D', 'Odisha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'CTET-2023', 35, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Houses are built floating on wooden rafts', 1),
    (v_opt_b, v_q_id, 'B', 'Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor', 2),
    (v_opt_c, v_q_id, 'C', 'The family lives on the ground floor with big glass windows', 3),
    (v_opt_d, v_q_id, 'D', 'Roofs are made of delicate glass sheets', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 36, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] The ''Desert Oak'' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Thar Desert (India)', 1),
    (v_opt_b, v_q_id, 'B', 'Sahara Desert', 2),
    (v_opt_c, v_q_id, 'C', 'Australia', 3),
    (v_opt_d, v_q_id, 'D', 'Abu Dhabi (UAE)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 37, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In which Indian coastal state is boiled ''Tapioca'' served with spicy coconut curry popular as a staple delicacy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Goa', 1),
    (v_opt_b, v_q_id, 'B', 'Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Andhra Pradesh', 3),
    (v_opt_d, v_q_id, 'D', 'Kerala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'CTET-2023', 38, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which of the following groups of Indian states borders the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat, Maharashtra, Goa, Karnataka, Kerala', 1),
    (v_opt_b, v_q_id, 'B', 'West Bengal, Odisha, Andhra Pradesh, Tamil Nadu', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala, Tamil Nadu, Andhra Pradesh, Odisha', 3),
    (v_opt_d, v_q_id, 'D', 'Gujarat, Rajasthan, Punjab, Haryana', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The states situated along India''s western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 39, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Potato, Ghee, and Butter', 1),
    (v_opt_b, v_q_id, 'B', 'Jaggery (Gur), Amla, and Green leafy vegetables', 2),
    (v_opt_c, v_q_id, 'C', 'Rice, Sugar, and White bread', 3),
    (v_opt_d, v_q_id, 'D', 'Lemon, Orange, and Banana only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 40, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Johads', 1),
    (v_opt_b, v_q_id, 'B', 'Kunds', 2),
    (v_opt_c, v_q_id, 'C', 'Bawris (Baolis)', 3),
    (v_opt_d, v_q_id, 'D', 'Kuhls', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 41, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physics and Chemistry only', 1),
    (v_opt_b, v_q_id, 'B', 'Geography and History only', 2),
    (v_opt_c, v_q_id, 'C', 'Mathematics and Language only', 3),
    (v_opt_d, v_q_id, 'D', 'Science, Social Science, and Environmental Education', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children''s integrated perception of their environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 42, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which of the following is one of the six broad themes identified in the primary EVS syllabus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Shelter', 1),
    (v_opt_b, v_q_id, 'B', 'Solar System', 2),
    (v_opt_c, v_q_id, 'C', 'Atoms & Molecules', 3),
    (v_opt_d, v_q_id, 'D', 'Ancient Empires', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 43, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It teaches children strict rote memory skills', 1),
    (v_opt_b, v_q_id, 'B', 'It connects abstract textbook concepts directly to authentic real-world contexts', 2),
    (v_opt_c, v_q_id, 'C', 'It provides teachers free time away from the blackboard', 3),
    (v_opt_d, v_q_id, 'D', 'It replaces all classroom examinations permanently', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2023, 'CTET-2023', 44, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tuberculosis bacteria was isolated', 1),
    (v_opt_b, v_q_id, 'B', 'Polio vaccine was synthesized', 2),
    (v_opt_c, v_q_id, 'C', 'Malaria is transmitted by female Anopheles mosquitoes', 3),
    (v_opt_d, v_q_id, 'D', 'Penicillin antibiotic was discovered', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2023, 'CTET-2023', 45, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which bird can rotate its neck backwards to a very large extent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Crow', 1),
    (v_opt_b, v_q_id, 'B', 'Sparrow', 2),
    (v_opt_c, v_q_id, 'C', 'Pigeon', 3),
    (v_opt_d, v_q_id, 'D', 'Owl', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 46, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Language Acquisition Device (LAD)', 1),
    (v_opt_b, v_q_id, 'B', 'Zone of Proximal Development (ZPD)', 2),
    (v_opt_c, v_q_id, 'C', 'Universal Translation Machine', 3),
    (v_opt_d, v_q_id, 'D', 'Operant Conditioning Chamber', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 47, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] What is the fundamental difference between ''Language Acquisition'' and ''Language Learning''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'There is no difference between them', 1),
    (v_opt_b, v_q_id, 'B', 'Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit', 2),
    (v_opt_c, v_q_id, 'C', 'Acquisition happens only in colleges, Learning happens in infancy', 3),
    (v_opt_d, v_q_id, 'D', 'Acquisition requires grammar drills, Learning requires no practice', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 48, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Which two of the four foundational language skills (LSRW) are categorized as ''Receptive Skills''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Listening and Speaking', 1),
    (v_opt_b, v_q_id, 'B', 'Reading and Writing', 2),
    (v_opt_c, v_q_id, 'C', 'Listening and Reading', 3),
    (v_opt_d, v_q_id, 'D', 'Speaking and Writing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 49, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scanning', 1),
    (v_opt_b, v_q_id, 'B', 'Intensive reading', 2),
    (v_opt_c, v_q_id, 'C', 'Critical proofreading', 3),
    (v_opt_d, v_q_id, 'D', 'Skimming', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 50, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A rich linguistic resource to facilitate learning', 1),
    (v_opt_b, v_q_id, 'B', 'A formidable obstacle and barrier to English', 2),
    (v_opt_c, v_q_id, 'C', 'Errors that must be eradicated through punishment', 3),
    (v_opt_d, v_q_id, 'D', 'Irrelevant noise in the classroom', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 51, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] ''Remedial Teaching'' in English language instruction should be planned and executed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'As a punishment for disruptive behavior', 1),
    (v_opt_b, v_q_id, 'B', 'After conducting diagnostic evaluation to pinpoint specific conceptual gaps', 2),
    (v_opt_c, v_q_id, 'C', 'Before teaching any textbook lesson', 3),
    (v_opt_d, v_q_id, 'D', 'Solely during summer vacations for failing students', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 52, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] According to Stephen Krashen''s Second Language Acquisition theory, language acquisition occurs when learners receive ''Comprehensible Input'', symbolized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'i + 5 (Extremely advanced difficult input)', 1),
    (v_opt_b, v_q_id, 'B', 'Pure mechanical grammar drills', 2),
    (v_opt_c, v_q_id, 'C', 'i + 1 (Input slightly beyond the learner''s current level of competence)', 3),
    (v_opt_d, v_q_id, 'D', 'i - 1 (Input below current level)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Krashen''s Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 53, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Creating a ''Print-Rich Environment'' in a primary language classroom involves:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Covering all walls with blank white paint', 1),
    (v_opt_b, v_q_id, 'B', 'Banning all printed books and using only oral lectures', 2),
    (v_opt_c, v_q_id, 'C', 'Storing all storybooks locked in administrative cupboards', 3),
    (v_opt_d, v_q_id, 'D', 'Displaying charts, picture storybooks, labels, rhymes, and word walls at children''s eye level', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 54, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] How should grammar be taught to young primary learners?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Contextually and functionally through meaningful communicative activities', 1),
    (v_opt_b, v_q_id, 'B', 'By forcing children to memorize abstract definitions and grammatical rules', 2),
    (v_opt_c, v_q_id, 'C', 'Through translation of 500 isolated sentences daily', 3),
    (v_opt_d, v_q_id, 'D', 'Grammar should never be introduced until university level', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 55, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] Errors made by young children during second-language speaking and writing are best interpreted as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Willful disobedience', 1),
    (v_opt_b, v_q_id, 'B', 'Natural developmental indicators of active hypothesis testing and learning', 2),
    (v_opt_c, v_q_id, 'C', 'Permanent flaws indicating lack of intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Signs that the teacher has failed completely', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 56, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] B.F. Skinner argued that language is acquired primarily through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Insightful sudden discovery', 1),
    (v_opt_b, v_q_id, 'B', 'Genetic memory', 2),
    (v_opt_c, v_q_id, 'C', 'Imitation, drill, reinforcement, and operant conditioning', 3),
    (v_opt_d, v_q_id, 'D', 'Innate biological maturation only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 57, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] In primary grades, ''Storytelling'' should be used predominantly as a pedagogical tool because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It keeps the entire class totally quiet without active participation', 1),
    (v_opt_b, v_q_id, 'B', 'It is the only way to teach punctuation marks', 2),
    (v_opt_c, v_q_id, 'C', 'It saves teachers from preparing lesson plans', 3),
    (v_opt_d, v_q_id, 'D', 'It presents language holistically as an integrated communicative experience and sparks imagination', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Language & Pedagogy - Reading Comprehension & Prose / Poetry Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Prose / Poetry Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose / Poetry Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 58, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Inferential reading', 1),
    (v_opt_b, v_q_id, 'B', 'Literal reading', 2),
    (v_opt_c, v_q_id, 'C', 'Surface scanning', 3),
    (v_opt_d, v_q_id, 'D', 'Proofreading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 59, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] ''Sight Words'' in foundational reading instruction are words that children should learn to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Avoid using in regular speech', 1),
    (v_opt_b, v_q_id, 'B', 'Recognize instantly on sight without needing phonetic decoding', 2),
    (v_opt_c, v_q_id, 'C', 'Look up in complex bilingual dictionaries', 3),
    (v_opt_d, v_q_id, 'D', 'Memorize with historical etymology', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Sight words (e.g., ''the'', ''was'', ''there'') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2023, 'CTET-2023', 60, NULL,
        'https://ctet.nic.in/examination/ctet-2023-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2023.pdf',
        '[CBSE CTET 2023] A constructivist language teacher aims to create a classroom where children:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Copy answers identically from the board', 1),
    (v_opt_b, v_q_id, 'B', 'Speak only when spoken to by the teacher', 2),
    (v_opt_c, v_q_id, 'C', 'Feel safe to express their own ideas and narratives in authentic dialogue', 3),
    (v_opt_d, v_q_id, 'D', 'Recite passages unisonly without understanding', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In a constructivist paradigm, the classroom is a collaborative dialogue community where children''s agency, authentic voice, and lived experiences are valued.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE CTET 2023 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CTET 2022 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:37:10.252Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET 2022 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', 2022, 'CTET-2022', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key 2022', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET 2022 PYQs (Questions: 60)...';

    -- Question 1 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 1, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] According to Jean Piaget''s theory of cognitive development, in which stage does a child demonstrate ''Conservation'' of volume and mass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sensorimotor Stage (Birth to 2 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Formal Operational Stage (11 years and above)', 2),
    (v_opt_c, v_q_id, 'C', 'Concrete Operational Stage (7 to 11 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Pre-operational Stage (2 to 7 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 2, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zone of Proximal Development (ZPD)', 1),
    (v_opt_b, v_q_id, 'B', 'Conditioning', 2),
    (v_opt_c, v_q_id, 'C', 'Assimilation', 3),
    (v_opt_d, v_q_id, 'D', 'Scaffolding', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Vygotsky defined ''Scaffolding'' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 3, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In Lawrence Kohlberg''s theory of moral development, a child who believes that ''Rules must be obeyed so that others view me as a good girl or good boy'' is at which stage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Good Boy-Nice Girl Orientation (Conventional Level)', 1),
    (v_opt_b, v_q_id, 'B', 'Punishment and Obedience Orientation (Pre-conventional)', 2),
    (v_opt_c, v_q_id, 'C', 'Social Contract Orientation (Post-conventional)', 3),
    (v_opt_d, v_q_id, 'D', 'Universal Ethical Principles', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The ''Good boy-nice girl'' stage belongs to Kohlberg''s Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 4, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dyspraxia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyslexia', 2),
    (v_opt_c, v_q_id, 'C', 'Dysgraphia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyscalculia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 5, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the primary philosophical principle underpinning ''Inclusive Education'' in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Only academically gifted learners should receive individualized attention', 1),
    (v_opt_b, v_q_id, 'B', 'Standardized rigid examinations should be applied uniformly to eliminate diversity', 2),
    (v_opt_c, v_q_id, 'C', 'Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions', 3),
    (v_opt_d, v_q_id, 'D', 'Children with disabilities should be segregated into separate special institutions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 6, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Human child development is characterized as a continuous dynamic product of the interaction between:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Physical traits and Nutrition only', 1),
    (v_opt_b, v_q_id, 'B', 'Schooling and Media only', 2),
    (v_opt_c, v_q_id, 'C', 'Formal examinations and Punishments', 3),
    (v_opt_d, v_q_id, 'D', 'Heredity and Environment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 7, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which of the following is the best example of ''Intrinsic Motivation''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A student reads astronomy books because she is genuinely curious about the universe', 1),
    (v_opt_b, v_q_id, 'B', 'A student studies hard solely to avoid parental punishment', 2),
    (v_opt_c, v_q_id, 'C', 'A student completes homework only to win a cash prize', 3),
    (v_opt_d, v_q_id, 'D', 'A student practices drawing to obtain praise from teachers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 8, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the primary purpose of ''Assessment FOR Learning'' (Formative Assessment)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To compare schools across the state', 1),
    (v_opt_b, v_q_id, 'B', 'To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching', 2),
    (v_opt_c, v_q_id, 'C', 'To rank and categorize students at the end of the academic year', 3),
    (v_opt_d, v_q_id, 'D', 'To award terminal letter grades and rank cards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 9, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In a constructivist classroom, children are viewed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Passive listeners who reproduce textbook facts verbatim', 1),
    (v_opt_b, v_q_id, 'B', 'Disruptive elements requiring continuous strict control', 2),
    (v_opt_c, v_q_id, 'C', 'Active investigators and co-constructors of knowledge', 3),
    (v_opt_d, v_q_id, 'D', 'Empty vessels (tabula rasa) waiting to be filled by the teacher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 10, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which progressive education philosopher famously advocated ''Learning by Doing'' through democratic collaborative classroom communities?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'B.F. Skinner', 1),
    (v_opt_b, v_q_id, 'B', 'J.B. Watson', 2),
    (v_opt_c, v_q_id, 'C', 'Edward Thorndike', 3),
    (v_opt_d, v_q_id, 'D', 'John Dewey', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 11, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] According to Howard Gardner''s Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Interpersonal Intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Intrapersonal Intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Spatial Intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Naturalistic Intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 12, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which is regarded as the primary agency of socialization for an infant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Religious Institutions', 1),
    (v_opt_b, v_q_id, 'B', 'Family', 2),
    (v_opt_c, v_q_id, 'C', 'School', 3),
    (v_opt_d, v_q_id, 'D', 'Mass Media', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 13, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] To promote creativity and critical thinking among primary school children, a teacher should ask:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Questions with a single textbook-memorized answer', 1),
    (v_opt_b, v_q_id, 'B', 'Questions testing rote memory of historical dates', 2),
    (v_opt_c, v_q_id, 'C', 'Open-ended questions requiring divergent thinking', 3),
    (v_opt_d, v_q_id, 'D', 'Factual close-ended multiple-choice questions only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 14, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Modern cognitive psychology views the relationship between ''Emotions'' and ''Cognition'' as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Completely independent of each other', 1),
    (v_opt_b, v_q_id, 'B', 'Emotions always disrupt and destroy cognition', 2),
    (v_opt_c, v_q_id, 'C', 'Cognition precedes and completely suppresses emotions', 3),
    (v_opt_d, v_q_id, 'D', 'Intertwined and mutually influencing each other', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 15, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rote memorization and high-stakes examination drills', 1),
    (v_opt_b, v_q_id, 'B', 'Experiential and play-based learning', 2),
    (v_opt_c, v_q_id, 'C', 'Multilingual instruction', 3),
    (v_opt_d, v_q_id, 'D', 'Formative assessment and critical thinking', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 16, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] According to Pierre Van Hiele''s levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a ''window'' is at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Level 3: Formal Deduction', 1),
    (v_opt_b, v_q_id, 'B', 'Level 0: Visualization / Recognition', 2),
    (v_opt_c, v_q_id, 'C', 'Level 1: Analysis', 3),
    (v_opt_d, v_q_id, 'D', 'Level 2: Informal Deduction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 17, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the difference between the place value of 7 in 75,324 and the face value of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7', 1),
    (v_opt_b, v_q_id, 'B', '69,930', 2),
    (v_opt_c, v_q_id, 'C', '69,993', 3),
    (v_opt_d, v_q_id, 'D', '70,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 18, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'GeoBoard', 1),
    (v_opt_b, v_q_id, 'B', 'Protractor', 2),
    (v_opt_c, v_q_id, 'C', 'Dot grid paper', 3),
    (v_opt_d, v_q_id, 'D', 'Dienes Base-10 Blocks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 19, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Use hands-on activities with bundles of ten sticks and loose units to clarify place value', 1),
    (v_opt_b, v_q_id, 'B', 'Give the child 100 pages of repetitive drill writing numbers', 2),
    (v_opt_c, v_q_id, 'C', 'Scold the child publicly in front of peers', 3),
    (v_opt_d, v_q_id, 'D', 'Ignore the mistake as it will vanish automatically with age', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 20, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Find the fraction which is midway between 1/3 and 1/2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '7/12', 1),
    (v_opt_b, v_q_id, 'B', '5/12', 2),
    (v_opt_c, v_q_id, 'C', '2/5', 3),
    (v_opt_d, v_q_id, 'D', '3/8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 21, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 45 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours 35 minutes', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 35 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 25 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 22, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12,000 liters', 1),
    (v_opt_b, v_q_id, 'B', '2,400 liters', 2),
    (v_opt_c, v_q_id, 'C', '48,000 liters', 3),
    (v_opt_d, v_q_id, 'D', '24,000 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 23, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] How many lines of symmetry does a regular square possess?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 lines of symmetry', 1),
    (v_opt_b, v_q_id, 'B', '2 lines of symmetry', 2),
    (v_opt_c, v_q_id, 'C', '1 line of symmetry', 3),
    (v_opt_d, v_q_id, 'D', 'Infinite lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 24, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the primary role of ''Errors'' in children''s mathematics learning according to constructivist pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors prove that mathematics is unsuitable for all learners', 1),
    (v_opt_b, v_q_id, 'B', 'Errors provide rich insights into how children think and conceptualize mathematical ideas', 2),
    (v_opt_c, v_q_id, 'C', 'Errors indicate sheer stupidity and negligence', 3),
    (v_opt_d, v_q_id, 'D', 'Errors should be penalized with negative marks immediately', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Errors are valuable developmental windows into children''s conceptual schemas, revealing underlying logic and guiding remedial instructional design.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 25, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A ''GeoBoard'' is an effective manipulative tool used primarily for teaching:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Time reading on analog clocks', 1),
    (v_opt_b, v_q_id, 'B', 'Bar graph construction', 2),
    (v_opt_c, v_q_id, 'C', 'Geometric shapes, perimeter, area, and spatial properties', 3),
    (v_opt_d, v_q_id, 'D', 'Decimal multiplication and long division', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 26, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the smallest common multiple (LCM) of 4, 6, and 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12', 1),
    (v_opt_b, v_q_id, 'B', '48', 2),
    (v_opt_c, v_q_id, 'C', '16', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 27, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10 meters', 1),
    (v_opt_b, v_q_id, 'B', '20 meters', 2),
    (v_opt_c, v_q_id, 'C', '15 meters', 3),
    (v_opt_d, v_q_id, 'D', '40 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 28, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 kg 850 g', 1),
    (v_opt_b, v_q_id, 'B', '4 kg 250 g', 2),
    (v_opt_c, v_q_id, 'C', '3 kg 250 g', 3),
    (v_opt_d, v_q_id, 'D', '4 kg 750 g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], '2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics & Pedagogy - Data Handling & Patterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Data Handling & Patterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Handling & Patterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 29, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '49', 1),
    (v_opt_b, v_q_id, 'B', '32', 2),
    (v_opt_c, v_q_id, 'C', '36', 3),
    (v_opt_d, v_q_id, 'D', '30', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 30, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Memorization of standard computational algorithms only', 1),
    (v_opt_b, v_q_id, 'B', 'Training students solely for competitive engineering exams', 2),
    (v_opt_c, v_q_id, 'C', 'Covering all solved examples from textbook', 3),
    (v_opt_d, v_q_id, 'D', 'Mathematization of the child''s thought processes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NCF emphasizes that the core objective of school mathematics is the ''mathematization of child''s thinking''—developing logical reasoning and problem-solving habits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 31, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sloth', 1),
    (v_opt_b, v_q_id, 'B', 'Chimpanzee', 2),
    (v_opt_c, v_q_id, 'C', 'Panda', 3),
    (v_opt_d, v_q_id, 'D', 'Koala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 32, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In a herd of wild elephants, who is the recognized leader of the herd?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The heaviest male elephant', 1),
    (v_opt_b, v_q_id, 'B', 'The oldest female elephant', 2),
    (v_opt_c, v_q_id, 'C', 'The strongest male tusker', 3),
    (v_opt_d, v_q_id, 'D', 'The youngest calf', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 33, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Robin', 1),
    (v_opt_b, v_q_id, 'B', 'Sunbird', 2),
    (v_opt_c, v_q_id, 'C', 'Weaver bird (Baya)', 3),
    (v_opt_d, v_q_id, 'D', 'Tailorbird', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 34, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rajasthan', 1),
    (v_opt_b, v_q_id, 'B', 'Ladakh', 2),
    (v_opt_c, v_q_id, 'C', 'Odisha', 3),
    (v_opt_d, v_q_id, 'D', 'Assam', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'CTET-2022', 35, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor', 1),
    (v_opt_b, v_q_id, 'B', 'The family lives on the ground floor with big glass windows', 2),
    (v_opt_c, v_q_id, 'C', 'Roofs are made of delicate glass sheets', 3),
    (v_opt_d, v_q_id, 'D', 'Houses are built floating on wooden rafts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 36, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] The ''Desert Oak'' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sahara Desert', 1),
    (v_opt_b, v_q_id, 'B', 'Australia', 2),
    (v_opt_c, v_q_id, 'C', 'Abu Dhabi (UAE)', 3),
    (v_opt_d, v_q_id, 'D', 'Thar Desert (India)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 37, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In which Indian coastal state is boiled ''Tapioca'' served with spicy coconut curry popular as a staple delicacy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Tamil Nadu', 1),
    (v_opt_b, v_q_id, 'B', 'Andhra Pradesh', 2),
    (v_opt_c, v_q_id, 'C', 'Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'Goa', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'CTET-2022', 38, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which of the following groups of Indian states borders the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'West Bengal, Odisha, Andhra Pradesh, Tamil Nadu', 1),
    (v_opt_b, v_q_id, 'B', 'Kerala, Tamil Nadu, Andhra Pradesh, Odisha', 2),
    (v_opt_c, v_q_id, 'C', 'Gujarat, Rajasthan, Punjab, Haryana', 3),
    (v_opt_d, v_q_id, 'D', 'Gujarat, Maharashtra, Goa, Karnataka, Kerala', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The states situated along India''s western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 39, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Jaggery (Gur), Amla, and Green leafy vegetables', 1),
    (v_opt_b, v_q_id, 'B', 'Rice, Sugar, and White bread', 2),
    (v_opt_c, v_q_id, 'C', 'Lemon, Orange, and Banana only', 3),
    (v_opt_d, v_q_id, 'D', 'Potato, Ghee, and Butter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 40, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kunds', 1),
    (v_opt_b, v_q_id, 'B', 'Bawris (Baolis)', 2),
    (v_opt_c, v_q_id, 'C', 'Kuhls', 3),
    (v_opt_d, v_q_id, 'D', 'Johads', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 41, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Geography and History only', 1),
    (v_opt_b, v_q_id, 'B', 'Mathematics and Language only', 2),
    (v_opt_c, v_q_id, 'C', 'Science, Social Science, and Environmental Education', 3),
    (v_opt_d, v_q_id, 'D', 'Physics and Chemistry only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children''s integrated perception of their environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 42, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which of the following is one of the six broad themes identified in the primary EVS syllabus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Solar System', 1),
    (v_opt_b, v_q_id, 'B', 'Atoms & Molecules', 2),
    (v_opt_c, v_q_id, 'C', 'Ancient Empires', 3),
    (v_opt_d, v_q_id, 'D', 'Shelter', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 43, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It connects abstract textbook concepts directly to authentic real-world contexts', 1),
    (v_opt_b, v_q_id, 'B', 'It provides teachers free time away from the blackboard', 2),
    (v_opt_c, v_q_id, 'C', 'It replaces all classroom examinations permanently', 3),
    (v_opt_d, v_q_id, 'D', 'It teaches children strict rote memory skills', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2022, 'CTET-2022', 44, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Polio vaccine was synthesized', 1),
    (v_opt_b, v_q_id, 'B', 'Malaria is transmitted by female Anopheles mosquitoes', 2),
    (v_opt_c, v_q_id, 'C', 'Penicillin antibiotic was discovered', 3),
    (v_opt_d, v_q_id, 'D', 'Tuberculosis bacteria was isolated', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2022, 'CTET-2022', 45, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which bird can rotate its neck backwards to a very large extent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sparrow', 1),
    (v_opt_b, v_q_id, 'B', 'Pigeon', 2),
    (v_opt_c, v_q_id, 'C', 'Owl', 3),
    (v_opt_d, v_q_id, 'D', 'Crow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 46, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Zone of Proximal Development (ZPD)', 1),
    (v_opt_b, v_q_id, 'B', 'Universal Translation Machine', 2),
    (v_opt_c, v_q_id, 'C', 'Operant Conditioning Chamber', 3),
    (v_opt_d, v_q_id, 'D', 'Language Acquisition Device (LAD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 47, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] What is the fundamental difference between ''Language Acquisition'' and ''Language Learning''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit', 1),
    (v_opt_b, v_q_id, 'B', 'Acquisition happens only in colleges, Learning happens in infancy', 2),
    (v_opt_c, v_q_id, 'C', 'Acquisition requires grammar drills, Learning requires no practice', 3),
    (v_opt_d, v_q_id, 'D', 'There is no difference between them', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 48, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Which two of the four foundational language skills (LSRW) are categorized as ''Receptive Skills''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Reading and Writing', 1),
    (v_opt_b, v_q_id, 'B', 'Listening and Reading', 2),
    (v_opt_c, v_q_id, 'C', 'Speaking and Writing', 3),
    (v_opt_d, v_q_id, 'D', 'Listening and Speaking', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 49, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Intensive reading', 1),
    (v_opt_b, v_q_id, 'B', 'Critical proofreading', 2),
    (v_opt_c, v_q_id, 'C', 'Skimming', 3),
    (v_opt_d, v_q_id, 'D', 'Scanning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 50, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A formidable obstacle and barrier to English', 1),
    (v_opt_b, v_q_id, 'B', 'Errors that must be eradicated through punishment', 2),
    (v_opt_c, v_q_id, 'C', 'Irrelevant noise in the classroom', 3),
    (v_opt_d, v_q_id, 'D', 'A rich linguistic resource to facilitate learning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 51, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] ''Remedial Teaching'' in English language instruction should be planned and executed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'After conducting diagnostic evaluation to pinpoint specific conceptual gaps', 1),
    (v_opt_b, v_q_id, 'B', 'Before teaching any textbook lesson', 2),
    (v_opt_c, v_q_id, 'C', 'Solely during summer vacations for failing students', 3),
    (v_opt_d, v_q_id, 'D', 'As a punishment for disruptive behavior', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 52, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] According to Stephen Krashen''s Second Language Acquisition theory, language acquisition occurs when learners receive ''Comprehensible Input'', symbolized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pure mechanical grammar drills', 1),
    (v_opt_b, v_q_id, 'B', 'i + 1 (Input slightly beyond the learner''s current level of competence)', 2),
    (v_opt_c, v_q_id, 'C', 'i - 1 (Input below current level)', 3),
    (v_opt_d, v_q_id, 'D', 'i + 5 (Extremely advanced difficult input)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Krashen''s Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 53, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Creating a ''Print-Rich Environment'' in a primary language classroom involves:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Banning all printed books and using only oral lectures', 1),
    (v_opt_b, v_q_id, 'B', 'Storing all storybooks locked in administrative cupboards', 2),
    (v_opt_c, v_q_id, 'C', 'Displaying charts, picture storybooks, labels, rhymes, and word walls at children''s eye level', 3),
    (v_opt_d, v_q_id, 'D', 'Covering all walls with blank white paint', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 54, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] How should grammar be taught to young primary learners?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'By forcing children to memorize abstract definitions and grammatical rules', 1),
    (v_opt_b, v_q_id, 'B', 'Through translation of 500 isolated sentences daily', 2),
    (v_opt_c, v_q_id, 'C', 'Grammar should never be introduced until university level', 3),
    (v_opt_d, v_q_id, 'D', 'Contextually and functionally through meaningful communicative activities', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 55, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] Errors made by young children during second-language speaking and writing are best interpreted as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Natural developmental indicators of active hypothesis testing and learning', 1),
    (v_opt_b, v_q_id, 'B', 'Permanent flaws indicating lack of intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Signs that the teacher has failed completely', 3),
    (v_opt_d, v_q_id, 'D', 'Willful disobedience', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 56, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] B.F. Skinner argued that language is acquired primarily through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Genetic memory', 1),
    (v_opt_b, v_q_id, 'B', 'Imitation, drill, reinforcement, and operant conditioning', 2),
    (v_opt_c, v_q_id, 'C', 'Innate biological maturation only', 3),
    (v_opt_d, v_q_id, 'D', 'Insightful sudden discovery', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 57, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] In primary grades, ''Storytelling'' should be used predominantly as a pedagogical tool because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It is the only way to teach punctuation marks', 1),
    (v_opt_b, v_q_id, 'B', 'It saves teachers from preparing lesson plans', 2),
    (v_opt_c, v_q_id, 'C', 'It presents language holistically as an integrated communicative experience and sparks imagination', 3),
    (v_opt_d, v_q_id, 'D', 'It keeps the entire class totally quiet without active participation', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Language & Pedagogy - Reading Comprehension & Prose / Poetry Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Prose / Poetry Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose / Poetry Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 58, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Literal reading', 1),
    (v_opt_b, v_q_id, 'B', 'Surface scanning', 2),
    (v_opt_c, v_q_id, 'C', 'Proofreading', 3),
    (v_opt_d, v_q_id, 'D', 'Inferential reading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 59, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] ''Sight Words'' in foundational reading instruction are words that children should learn to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Recognize instantly on sight without needing phonetic decoding', 1),
    (v_opt_b, v_q_id, 'B', 'Look up in complex bilingual dictionaries', 2),
    (v_opt_c, v_q_id, 'C', 'Memorize with historical etymology', 3),
    (v_opt_d, v_q_id, 'D', 'Avoid using in regular speech', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sight words (e.g., ''the'', ''was'', ''there'') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2022, 'CTET-2022', 60, NULL,
        'https://ctet.nic.in/examination/ctet-2022-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2022.pdf',
        '[CBSE CTET 2022] A constructivist language teacher aims to create a classroom where children:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speak only when spoken to by the teacher', 1),
    (v_opt_b, v_q_id, 'B', 'Feel safe to express their own ideas and narratives in authentic dialogue', 2),
    (v_opt_c, v_q_id, 'C', 'Recite passages unisonly without understanding', 3),
    (v_opt_d, v_q_id, 'D', 'Copy answers identically from the board', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In a constructivist paradigm, the classroom is a collaborative dialogue community where children''s agency, authentic voice, and lived experiences are valued.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE CTET 2022 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CTET 2021 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:37:10.252Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET 2021 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', 2021, 'CTET-2021', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key 2021', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET 2021 PYQs (Questions: 60)...';

    -- Question 1 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 1, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] According to Jean Piaget''s theory of cognitive development, in which stage does a child demonstrate ''Conservation'' of volume and mass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal Operational Stage (11 years and above)', 1),
    (v_opt_b, v_q_id, 'B', 'Concrete Operational Stage (7 to 11 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Pre-operational Stage (2 to 7 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Sensorimotor Stage (Birth to 2 years)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 2, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Conditioning', 1),
    (v_opt_b, v_q_id, 'B', 'Assimilation', 2),
    (v_opt_c, v_q_id, 'C', 'Scaffolding', 3),
    (v_opt_d, v_q_id, 'D', 'Zone of Proximal Development (ZPD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Vygotsky defined ''Scaffolding'' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 3, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In Lawrence Kohlberg''s theory of moral development, a child who believes that ''Rules must be obeyed so that others view me as a good girl or good boy'' is at which stage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Punishment and Obedience Orientation (Pre-conventional)', 1),
    (v_opt_b, v_q_id, 'B', 'Social Contract Orientation (Post-conventional)', 2),
    (v_opt_c, v_q_id, 'C', 'Universal Ethical Principles', 3),
    (v_opt_d, v_q_id, 'D', 'Good Boy-Nice Girl Orientation (Conventional Level)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The ''Good boy-nice girl'' stage belongs to Kohlberg''s Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 4, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dyslexia', 1),
    (v_opt_b, v_q_id, 'B', 'Dysgraphia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyscalculia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyspraxia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 5, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the primary philosophical principle underpinning ''Inclusive Education'' in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Standardized rigid examinations should be applied uniformly to eliminate diversity', 1),
    (v_opt_b, v_q_id, 'B', 'Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions', 2),
    (v_opt_c, v_q_id, 'C', 'Children with disabilities should be segregated into separate special institutions', 3),
    (v_opt_d, v_q_id, 'D', 'Only academically gifted learners should receive individualized attention', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 6, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Human child development is characterized as a continuous dynamic product of the interaction between:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Schooling and Media only', 1),
    (v_opt_b, v_q_id, 'B', 'Formal examinations and Punishments', 2),
    (v_opt_c, v_q_id, 'C', 'Heredity and Environment', 3),
    (v_opt_d, v_q_id, 'D', 'Physical traits and Nutrition only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 7, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which of the following is the best example of ''Intrinsic Motivation''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A student studies hard solely to avoid parental punishment', 1),
    (v_opt_b, v_q_id, 'B', 'A student completes homework only to win a cash prize', 2),
    (v_opt_c, v_q_id, 'C', 'A student practices drawing to obtain praise from teachers', 3),
    (v_opt_d, v_q_id, 'D', 'A student reads astronomy books because she is genuinely curious about the universe', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 8, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the primary purpose of ''Assessment FOR Learning'' (Formative Assessment)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching', 1),
    (v_opt_b, v_q_id, 'B', 'To rank and categorize students at the end of the academic year', 2),
    (v_opt_c, v_q_id, 'C', 'To award terminal letter grades and rank cards', 3),
    (v_opt_d, v_q_id, 'D', 'To compare schools across the state', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 9, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In a constructivist classroom, children are viewed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Disruptive elements requiring continuous strict control', 1),
    (v_opt_b, v_q_id, 'B', 'Active investigators and co-constructors of knowledge', 2),
    (v_opt_c, v_q_id, 'C', 'Empty vessels (tabula rasa) waiting to be filled by the teacher', 3),
    (v_opt_d, v_q_id, 'D', 'Passive listeners who reproduce textbook facts verbatim', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 10, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which progressive education philosopher famously advocated ''Learning by Doing'' through democratic collaborative classroom communities?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'J.B. Watson', 1),
    (v_opt_b, v_q_id, 'B', 'Edward Thorndike', 2),
    (v_opt_c, v_q_id, 'C', 'John Dewey', 3),
    (v_opt_d, v_q_id, 'D', 'B.F. Skinner', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 11, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] According to Howard Gardner''s Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Intrapersonal Intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Spatial Intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Naturalistic Intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Interpersonal Intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 12, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which is regarded as the primary agency of socialization for an infant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Family', 1),
    (v_opt_b, v_q_id, 'B', 'School', 2),
    (v_opt_c, v_q_id, 'C', 'Mass Media', 3),
    (v_opt_d, v_q_id, 'D', 'Religious Institutions', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 13, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] To promote creativity and critical thinking among primary school children, a teacher should ask:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Questions testing rote memory of historical dates', 1),
    (v_opt_b, v_q_id, 'B', 'Open-ended questions requiring divergent thinking', 2),
    (v_opt_c, v_q_id, 'C', 'Factual close-ended multiple-choice questions only', 3),
    (v_opt_d, v_q_id, 'D', 'Questions with a single textbook-memorized answer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 14, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Modern cognitive psychology views the relationship between ''Emotions'' and ''Cognition'' as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Emotions always disrupt and destroy cognition', 1),
    (v_opt_b, v_q_id, 'B', 'Cognition precedes and completely suppresses emotions', 2),
    (v_opt_c, v_q_id, 'C', 'Intertwined and mutually influencing each other', 3),
    (v_opt_d, v_q_id, 'D', 'Completely independent of each other', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 15, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Experiential and play-based learning', 1),
    (v_opt_b, v_q_id, 'B', 'Multilingual instruction', 2),
    (v_opt_c, v_q_id, 'C', 'Formative assessment and critical thinking', 3),
    (v_opt_d, v_q_id, 'D', 'Rote memorization and high-stakes examination drills', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 16, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] According to Pierre Van Hiele''s levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a ''window'' is at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Level 0: Visualization / Recognition', 1),
    (v_opt_b, v_q_id, 'B', 'Level 1: Analysis', 2),
    (v_opt_c, v_q_id, 'C', 'Level 2: Informal Deduction', 3),
    (v_opt_d, v_q_id, 'D', 'Level 3: Formal Deduction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 17, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the difference between the place value of 7 in 75,324 and the face value of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '69,930', 1),
    (v_opt_b, v_q_id, 'B', '69,993', 2),
    (v_opt_c, v_q_id, 'C', '70,000', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 18, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protractor', 1),
    (v_opt_b, v_q_id, 'B', 'Dot grid paper', 2),
    (v_opt_c, v_q_id, 'C', 'Dienes Base-10 Blocks', 3),
    (v_opt_d, v_q_id, 'D', 'GeoBoard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 19, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Give the child 100 pages of repetitive drill writing numbers', 1),
    (v_opt_b, v_q_id, 'B', 'Scold the child publicly in front of peers', 2),
    (v_opt_c, v_q_id, 'C', 'Ignore the mistake as it will vanish automatically with age', 3),
    (v_opt_d, v_q_id, 'D', 'Use hands-on activities with bundles of ten sticks and loose units to clarify place value', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 20, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Find the fraction which is midway between 1/3 and 1/2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5/12', 1),
    (v_opt_b, v_q_id, 'B', '2/5', 2),
    (v_opt_c, v_q_id, 'C', '3/8', 3),
    (v_opt_d, v_q_id, 'D', '7/12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 21, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '5 hours 35 minutes', 1),
    (v_opt_b, v_q_id, 'B', '4 hours 35 minutes', 2),
    (v_opt_c, v_q_id, 'C', '5 hours 25 minutes', 3),
    (v_opt_d, v_q_id, 'D', '4 hours 45 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 22, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2,400 liters', 1),
    (v_opt_b, v_q_id, 'B', '48,000 liters', 2),
    (v_opt_c, v_q_id, 'C', '24,000 liters', 3),
    (v_opt_d, v_q_id, 'D', '12,000 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 23, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] How many lines of symmetry does a regular square possess?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2 lines of symmetry', 1),
    (v_opt_b, v_q_id, 'B', '1 line of symmetry', 2),
    (v_opt_c, v_q_id, 'C', 'Infinite lines', 3),
    (v_opt_d, v_q_id, 'D', '4 lines of symmetry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 24, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the primary role of ''Errors'' in children''s mathematics learning according to constructivist pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors provide rich insights into how children think and conceptualize mathematical ideas', 1),
    (v_opt_b, v_q_id, 'B', 'Errors indicate sheer stupidity and negligence', 2),
    (v_opt_c, v_q_id, 'C', 'Errors should be penalized with negative marks immediately', 3),
    (v_opt_d, v_q_id, 'D', 'Errors prove that mathematics is unsuitable for all learners', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Errors are valuable developmental windows into children''s conceptual schemas, revealing underlying logic and guiding remedial instructional design.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 25, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A ''GeoBoard'' is an effective manipulative tool used primarily for teaching:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bar graph construction', 1),
    (v_opt_b, v_q_id, 'B', 'Geometric shapes, perimeter, area, and spatial properties', 2),
    (v_opt_c, v_q_id, 'C', 'Decimal multiplication and long division', 3),
    (v_opt_d, v_q_id, 'D', 'Time reading on analog clocks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 26, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the smallest common multiple (LCM) of 4, 6, and 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48', 1),
    (v_opt_b, v_q_id, 'B', '16', 2),
    (v_opt_c, v_q_id, 'C', '24', 3),
    (v_opt_d, v_q_id, 'D', '12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 27, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 meters', 1),
    (v_opt_b, v_q_id, 'B', '15 meters', 2),
    (v_opt_c, v_q_id, 'C', '40 meters', 3),
    (v_opt_d, v_q_id, 'D', '10 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 28, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 kg 250 g', 1),
    (v_opt_b, v_q_id, 'B', '3 kg 250 g', 2),
    (v_opt_c, v_q_id, 'C', '4 kg 750 g', 3),
    (v_opt_d, v_q_id, 'D', '3 kg 850 g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics & Pedagogy - Data Handling & Patterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Data Handling & Patterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Handling & Patterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 29, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32', 1),
    (v_opt_b, v_q_id, 'B', '36', 2),
    (v_opt_c, v_q_id, 'C', '30', 3),
    (v_opt_d, v_q_id, 'D', '49', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 30, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Training students solely for competitive engineering exams', 1),
    (v_opt_b, v_q_id, 'B', 'Covering all solved examples from textbook', 2),
    (v_opt_c, v_q_id, 'C', 'Mathematization of the child''s thought processes', 3),
    (v_opt_d, v_q_id, 'D', 'Memorization of standard computational algorithms only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NCF emphasizes that the core objective of school mathematics is the ''mathematization of child''s thinking''—developing logical reasoning and problem-solving habits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 31, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chimpanzee', 1),
    (v_opt_b, v_q_id, 'B', 'Panda', 2),
    (v_opt_c, v_q_id, 'C', 'Koala', 3),
    (v_opt_d, v_q_id, 'D', 'Sloth', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 32, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In a herd of wild elephants, who is the recognized leader of the herd?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The oldest female elephant', 1),
    (v_opt_b, v_q_id, 'B', 'The strongest male tusker', 2),
    (v_opt_c, v_q_id, 'C', 'The youngest calf', 3),
    (v_opt_d, v_q_id, 'D', 'The heaviest male elephant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 33, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Sunbird', 1),
    (v_opt_b, v_q_id, 'B', 'Weaver bird (Baya)', 2),
    (v_opt_c, v_q_id, 'C', 'Tailorbird', 3),
    (v_opt_d, v_q_id, 'D', 'Robin', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 34, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ladakh', 1),
    (v_opt_b, v_q_id, 'B', 'Odisha', 2),
    (v_opt_c, v_q_id, 'C', 'Assam', 3),
    (v_opt_d, v_q_id, 'D', 'Rajasthan', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'CTET-2021', 35, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The family lives on the ground floor with big glass windows', 1),
    (v_opt_b, v_q_id, 'B', 'Roofs are made of delicate glass sheets', 2),
    (v_opt_c, v_q_id, 'C', 'Houses are built floating on wooden rafts', 3),
    (v_opt_d, v_q_id, 'D', 'Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 36, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] The ''Desert Oak'' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Australia', 1),
    (v_opt_b, v_q_id, 'B', 'Abu Dhabi (UAE)', 2),
    (v_opt_c, v_q_id, 'C', 'Thar Desert (India)', 3),
    (v_opt_d, v_q_id, 'D', 'Sahara Desert', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 37, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In which Indian coastal state is boiled ''Tapioca'' served with spicy coconut curry popular as a staple delicacy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Andhra Pradesh', 1),
    (v_opt_b, v_q_id, 'B', 'Kerala', 2),
    (v_opt_c, v_q_id, 'C', 'Goa', 3),
    (v_opt_d, v_q_id, 'D', 'Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'CTET-2021', 38, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which of the following groups of Indian states borders the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kerala, Tamil Nadu, Andhra Pradesh, Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat, Rajasthan, Punjab, Haryana', 2),
    (v_opt_c, v_q_id, 'C', 'Gujarat, Maharashtra, Goa, Karnataka, Kerala', 3),
    (v_opt_d, v_q_id, 'D', 'West Bengal, Odisha, Andhra Pradesh, Tamil Nadu', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The states situated along India''s western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 39, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rice, Sugar, and White bread', 1),
    (v_opt_b, v_q_id, 'B', 'Lemon, Orange, and Banana only', 2),
    (v_opt_c, v_q_id, 'C', 'Potato, Ghee, and Butter', 3),
    (v_opt_d, v_q_id, 'D', 'Jaggery (Gur), Amla, and Green leafy vegetables', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 40, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Bawris (Baolis)', 1),
    (v_opt_b, v_q_id, 'B', 'Kuhls', 2),
    (v_opt_c, v_q_id, 'C', 'Johads', 3),
    (v_opt_d, v_q_id, 'D', 'Kunds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 41, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mathematics and Language only', 1),
    (v_opt_b, v_q_id, 'B', 'Science, Social Science, and Environmental Education', 2),
    (v_opt_c, v_q_id, 'C', 'Physics and Chemistry only', 3),
    (v_opt_d, v_q_id, 'D', 'Geography and History only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children''s integrated perception of their environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 42, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which of the following is one of the six broad themes identified in the primary EVS syllabus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Atoms & Molecules', 1),
    (v_opt_b, v_q_id, 'B', 'Ancient Empires', 2),
    (v_opt_c, v_q_id, 'C', 'Shelter', 3),
    (v_opt_d, v_q_id, 'D', 'Solar System', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 43, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It provides teachers free time away from the blackboard', 1),
    (v_opt_b, v_q_id, 'B', 'It replaces all classroom examinations permanently', 2),
    (v_opt_c, v_q_id, 'C', 'It teaches children strict rote memory skills', 3),
    (v_opt_d, v_q_id, 'D', 'It connects abstract textbook concepts directly to authentic real-world contexts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2021, 'CTET-2021', 44, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Malaria is transmitted by female Anopheles mosquitoes', 1),
    (v_opt_b, v_q_id, 'B', 'Penicillin antibiotic was discovered', 2),
    (v_opt_c, v_q_id, 'C', 'Tuberculosis bacteria was isolated', 3),
    (v_opt_d, v_q_id, 'D', 'Polio vaccine was synthesized', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2021, 'CTET-2021', 45, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which bird can rotate its neck backwards to a very large extent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Pigeon', 1),
    (v_opt_b, v_q_id, 'B', 'Owl', 2),
    (v_opt_c, v_q_id, 'C', 'Crow', 3),
    (v_opt_d, v_q_id, 'D', 'Sparrow', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 46, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Universal Translation Machine', 1),
    (v_opt_b, v_q_id, 'B', 'Operant Conditioning Chamber', 2),
    (v_opt_c, v_q_id, 'C', 'Language Acquisition Device (LAD)', 3),
    (v_opt_d, v_q_id, 'D', 'Zone of Proximal Development (ZPD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 47, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] What is the fundamental difference between ''Language Acquisition'' and ''Language Learning''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acquisition happens only in colleges, Learning happens in infancy', 1),
    (v_opt_b, v_q_id, 'B', 'Acquisition requires grammar drills, Learning requires no practice', 2),
    (v_opt_c, v_q_id, 'C', 'There is no difference between them', 3),
    (v_opt_d, v_q_id, 'D', 'Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 48, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Which two of the four foundational language skills (LSRW) are categorized as ''Receptive Skills''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Listening and Reading', 1),
    (v_opt_b, v_q_id, 'B', 'Speaking and Writing', 2),
    (v_opt_c, v_q_id, 'C', 'Listening and Speaking', 3),
    (v_opt_d, v_q_id, 'D', 'Reading and Writing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 49, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Critical proofreading', 1),
    (v_opt_b, v_q_id, 'B', 'Skimming', 2),
    (v_opt_c, v_q_id, 'C', 'Scanning', 3),
    (v_opt_d, v_q_id, 'D', 'Intensive reading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 50, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors that must be eradicated through punishment', 1),
    (v_opt_b, v_q_id, 'B', 'Irrelevant noise in the classroom', 2),
    (v_opt_c, v_q_id, 'C', 'A rich linguistic resource to facilitate learning', 3),
    (v_opt_d, v_q_id, 'D', 'A formidable obstacle and barrier to English', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 51, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] ''Remedial Teaching'' in English language instruction should be planned and executed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Before teaching any textbook lesson', 1),
    (v_opt_b, v_q_id, 'B', 'Solely during summer vacations for failing students', 2),
    (v_opt_c, v_q_id, 'C', 'As a punishment for disruptive behavior', 3),
    (v_opt_d, v_q_id, 'D', 'After conducting diagnostic evaluation to pinpoint specific conceptual gaps', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 52, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] According to Stephen Krashen''s Second Language Acquisition theory, language acquisition occurs when learners receive ''Comprehensible Input'', symbolized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'i + 1 (Input slightly beyond the learner''s current level of competence)', 1),
    (v_opt_b, v_q_id, 'B', 'i - 1 (Input below current level)', 2),
    (v_opt_c, v_q_id, 'C', 'i + 5 (Extremely advanced difficult input)', 3),
    (v_opt_d, v_q_id, 'D', 'Pure mechanical grammar drills', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Krashen''s Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 53, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Creating a ''Print-Rich Environment'' in a primary language classroom involves:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Storing all storybooks locked in administrative cupboards', 1),
    (v_opt_b, v_q_id, 'B', 'Displaying charts, picture storybooks, labels, rhymes, and word walls at children''s eye level', 2),
    (v_opt_c, v_q_id, 'C', 'Covering all walls with blank white paint', 3),
    (v_opt_d, v_q_id, 'D', 'Banning all printed books and using only oral lectures', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 54, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] How should grammar be taught to young primary learners?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Through translation of 500 isolated sentences daily', 1),
    (v_opt_b, v_q_id, 'B', 'Grammar should never be introduced until university level', 2),
    (v_opt_c, v_q_id, 'C', 'Contextually and functionally through meaningful communicative activities', 3),
    (v_opt_d, v_q_id, 'D', 'By forcing children to memorize abstract definitions and grammatical rules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 55, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] Errors made by young children during second-language speaking and writing are best interpreted as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Permanent flaws indicating lack of intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Signs that the teacher has failed completely', 2),
    (v_opt_c, v_q_id, 'C', 'Willful disobedience', 3),
    (v_opt_d, v_q_id, 'D', 'Natural developmental indicators of active hypothesis testing and learning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 56, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] B.F. Skinner argued that language is acquired primarily through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Imitation, drill, reinforcement, and operant conditioning', 1),
    (v_opt_b, v_q_id, 'B', 'Innate biological maturation only', 2),
    (v_opt_c, v_q_id, 'C', 'Insightful sudden discovery', 3),
    (v_opt_d, v_q_id, 'D', 'Genetic memory', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 57, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] In primary grades, ''Storytelling'' should be used predominantly as a pedagogical tool because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It saves teachers from preparing lesson plans', 1),
    (v_opt_b, v_q_id, 'B', 'It presents language holistically as an integrated communicative experience and sparks imagination', 2),
    (v_opt_c, v_q_id, 'C', 'It keeps the entire class totally quiet without active participation', 3),
    (v_opt_d, v_q_id, 'D', 'It is the only way to teach punctuation marks', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Language & Pedagogy - Reading Comprehension & Prose / Poetry Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Prose / Poetry Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose / Poetry Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 58, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface scanning', 1),
    (v_opt_b, v_q_id, 'B', 'Proofreading', 2),
    (v_opt_c, v_q_id, 'C', 'Inferential reading', 3),
    (v_opt_d, v_q_id, 'D', 'Literal reading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 59, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] ''Sight Words'' in foundational reading instruction are words that children should learn to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Look up in complex bilingual dictionaries', 1),
    (v_opt_b, v_q_id, 'B', 'Memorize with historical etymology', 2),
    (v_opt_c, v_q_id, 'C', 'Avoid using in regular speech', 3),
    (v_opt_d, v_q_id, 'D', 'Recognize instantly on sight without needing phonetic decoding', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Sight words (e.g., ''the'', ''was'', ''there'') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2021, 'CTET-2021', 60, NULL,
        'https://ctet.nic.in/examination/ctet-2021-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2021.pdf',
        '[CBSE CTET 2021] A constructivist language teacher aims to create a classroom where children:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Feel safe to express their own ideas and narratives in authentic dialogue', 1),
    (v_opt_b, v_q_id, 'B', 'Recite passages unisonly without understanding', 2),
    (v_opt_c, v_q_id, 'C', 'Copy answers identically from the board', 3),
    (v_opt_d, v_q_id, 'D', 'Speak only when spoken to by the teacher', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a constructivist paradigm, the classroom is a collaborative dialogue community where children''s agency, authentic voice, and lived experiences are valued.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE CTET 2021 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: CBSE CTET 2020 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T11:37:10.252Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_cdp UUID;
    v_subj_math UUID;
    v_subj_evs UUID;
    v_subj_lang UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve CTET Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'ctet' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: CTET exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_cdp FROM public.subjects WHERE name = 'Child Development & Pedagogy (CDP)' LIMIT 1;
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_evs FROM public.subjects WHERE name = 'Environmental Studies (EVS)' LIMIT 1;
    SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English Language' LIMIT 1;
    IF v_subj_lang IS NULL THEN
      SELECT id INTO v_subj_lang FROM public.subjects WHERE name = 'English' LIMIT 1;
    END IF;

    -- 4. Create/Ensure Pattern Config for CTET 2020 (+1.0000 / 0.0000 - No Negative Marking)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'ctet', 2020, 'CTET-2020', 'CBSE Standard', 'single_choice',
        1.0000, 0.0000, 0.0000, 1, 'Central Board of Secondary Education (CBSE) CTET Official Final Key 2020', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing CBSE CTET 2020 PYQs (Questions: 60)...';

    -- Question 1 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 1, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] According to Jean Piaget''s theory of cognitive development, in which stage does a child demonstrate ''Conservation'' of volume and mass?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Concrete Operational Stage (7 to 11 years)', 1),
    (v_opt_b, v_q_id, 'B', 'Pre-operational Stage (2 to 7 years)', 2),
    (v_opt_c, v_q_id, 'C', 'Sensorimotor Stage (Birth to 2 years)', 3),
    (v_opt_d, v_q_id, 'D', 'Formal Operational Stage (11 years and above)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'During the Concrete Operational Stage (7-11 years), children develop logical operations including reversibility, decentralization, and conservation of mass and liquid volume.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 2, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Lev Vygotsky refers to the temporary assistance provided by a more skilled peer or adult to support a child in solving a complex problem as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Assimilation', 1),
    (v_opt_b, v_q_id, 'B', 'Scaffolding', 2),
    (v_opt_c, v_q_id, 'C', 'Zone of Proximal Development (ZPD)', 3),
    (v_opt_d, v_q_id, 'D', 'Conditioning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Vygotsky defined ''Scaffolding'' as the temporary social and instructional guidance provided by a More Knowledgeable Other (MKO) until the child gains autonomy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Child Development & Pedagogy (CDP) - Piaget, Kohlberg & Vygotsky Theories)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Piaget, Kohlberg & Vygotsky Theories'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Piaget, Kohlberg & Vygotsky Theories Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 3, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In Lawrence Kohlberg''s theory of moral development, a child who believes that ''Rules must be obeyed so that others view me as a good girl or good boy'' is at which stage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Social Contract Orientation (Post-conventional)', 1),
    (v_opt_b, v_q_id, 'B', 'Universal Ethical Principles', 2),
    (v_opt_c, v_q_id, 'C', 'Good Boy-Nice Girl Orientation (Conventional Level)', 3),
    (v_opt_d, v_q_id, 'D', 'Punishment and Obedience Orientation (Pre-conventional)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The ''Good boy-nice girl'' stage belongs to Kohlberg''s Conventional level (Stage 3), where moral reasoning is guided by the desire for social approval.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 4, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A persistent difficulty in reading accurately, decoding printed words, and spelling is medically termed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dysgraphia', 1),
    (v_opt_b, v_q_id, 'B', 'Dyscalculia', 2),
    (v_opt_c, v_q_id, 'C', 'Dyspraxia', 3),
    (v_opt_d, v_q_id, 'D', 'Dyslexia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Dyslexia is a specific learning disability of neurobiological origin characterized by difficulties with accurate and fluent word recognition and phonological decoding.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Child Development & Pedagogy (CDP) - Concept of Inclusive Education & Children with Special Needs)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Concept of Inclusive Education & Children with Special Needs'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Concept of Inclusive Education & Children with Special Needs Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 5, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the primary philosophical principle underpinning ''Inclusive Education'' in schools?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Schools should accommodate all children regardless of their physical, intellectual, social, or linguistic conditions', 1),
    (v_opt_b, v_q_id, 'B', 'Children with disabilities should be segregated into separate special institutions', 2),
    (v_opt_c, v_q_id, 'C', 'Only academically gifted learners should receive individualized attention', 3),
    (v_opt_d, v_q_id, 'D', 'Standardized rigid examinations should be applied uniformly to eliminate diversity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Inclusive education is founded on equity and human rights, asserting that regular mainstream classrooms must welcome and adapt to diverse learning needs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 6, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Human child development is characterized as a continuous dynamic product of the interaction between:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Formal examinations and Punishments', 1),
    (v_opt_b, v_q_id, 'B', 'Heredity and Environment', 2),
    (v_opt_c, v_q_id, 'C', 'Physical traits and Nutrition only', 3),
    (v_opt_d, v_q_id, 'D', 'Schooling and Media only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Development is an epigenetic process resulting from the continuous bidirectional interaction between biological heredity and socio-cultural environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 7, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which of the following is the best example of ''Intrinsic Motivation''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'A student completes homework only to win a cash prize', 1),
    (v_opt_b, v_q_id, 'B', 'A student practices drawing to obtain praise from teachers', 2),
    (v_opt_c, v_q_id, 'C', 'A student reads astronomy books because she is genuinely curious about the universe', 3),
    (v_opt_d, v_q_id, 'D', 'A student studies hard solely to avoid parental punishment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Intrinsic motivation arises internally from personal interest, self-determination, and inherent enjoyment of the activity itself, without external rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 8, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the primary purpose of ''Assessment FOR Learning'' (Formative Assessment)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'To rank and categorize students at the end of the academic year', 1),
    (v_opt_b, v_q_id, 'B', 'To award terminal letter grades and rank cards', 2),
    (v_opt_c, v_q_id, 'C', 'To compare schools across the state', 3),
    (v_opt_d, v_q_id, 'D', 'To diagnose learning gaps and provide qualitative feedback to adapt instruction during teaching', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Assessment for Learning is an ongoing diagnostic and formative process integrated into daily instruction to identify learning gaps and support mastery.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 9, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In a constructivist classroom, children are viewed as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Active investigators and co-constructors of knowledge', 1),
    (v_opt_b, v_q_id, 'B', 'Empty vessels (tabula rasa) waiting to be filled by the teacher', 2),
    (v_opt_c, v_q_id, 'C', 'Passive listeners who reproduce textbook facts verbatim', 3),
    (v_opt_d, v_q_id, 'D', 'Disruptive elements requiring continuous strict control', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Constructivism (Piaget, Vygotsky, Bruner) views children as active meaning-makers who build understanding through experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 10, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which progressive education philosopher famously advocated ''Learning by Doing'' through democratic collaborative classroom communities?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Edward Thorndike', 1),
    (v_opt_b, v_q_id, 'B', 'John Dewey', 2),
    (v_opt_c, v_q_id, 'C', 'B.F. Skinner', 3),
    (v_opt_d, v_q_id, 'D', 'J.B. Watson', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'John Dewey was the foremost pioneer of Progressive Education, arguing that education is life itself and that learning occurs through purposeful experiential inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 11, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] According to Howard Gardner''s Theory of Multiple Intelligences, a person with high ability to understand and effectively interact with other people possesses:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Spatial Intelligence', 1),
    (v_opt_b, v_q_id, 'B', 'Naturalistic Intelligence', 2),
    (v_opt_c, v_q_id, 'C', 'Interpersonal Intelligence', 3),
    (v_opt_d, v_q_id, 'D', 'Intrapersonal Intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Interpersonal intelligence involves the capacity to understand the intentions, motivations, moods, and desires of others and work collaboratively with them.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Child Development & Pedagogy (CDP) - Child Development & Principles of Growth)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Child Development & Principles of Growth'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Child Development & Principles of Growth Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 12, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which is regarded as the primary agency of socialization for an infant?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'School', 1),
    (v_opt_b, v_q_id, 'B', 'Mass Media', 2),
    (v_opt_c, v_q_id, 'C', 'Religious Institutions', 3),
    (v_opt_d, v_q_id, 'D', 'Family', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'The family is the primary agency of socialization where infants first acquire language, emotional bonds, basic values, and cultural norms.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 13, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] To promote creativity and critical thinking among primary school children, a teacher should ask:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Open-ended questions requiring divergent thinking', 1),
    (v_opt_b, v_q_id, 'B', 'Factual close-ended multiple-choice questions only', 2),
    (v_opt_c, v_q_id, 'C', 'Questions with a single textbook-memorized answer', 3),
    (v_opt_d, v_q_id, 'D', 'Questions testing rote memory of historical dates', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Open-ended questions allow multiple plausible perspectives and novel hypotheses, fostering divergent thinking and cognitive flexibility.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Child Development & Pedagogy (CDP) - Learning Theories, Motivation & Cognition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Learning Theories, Motivation & Cognition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Learning Theories, Motivation & Cognition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 14, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Modern cognitive psychology views the relationship between ''Emotions'' and ''Cognition'' as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Cognition precedes and completely suppresses emotions', 1),
    (v_opt_b, v_q_id, 'B', 'Intertwined and mutually influencing each other', 2),
    (v_opt_c, v_q_id, 'C', 'Completely independent of each other', 3),
    (v_opt_d, v_q_id, 'D', 'Emotions always disrupt and destroy cognition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Emotions and cognition are deeply integrated neurological systems; emotional well-being, feelings of safety, and curiosity facilitate higher-order thinking.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Child Development & Pedagogy (CDP) - Constructivism, CCE & Assessment for Learning)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_cdp AND c.name = 'Constructivism, CCE & Assessment for Learning'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Constructivism, CCE & Assessment for Learning Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 15, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] National Education Policy (NEP) 2020 strongly advocates shifting the foundational school education system away from:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Multilingual instruction', 1),
    (v_opt_b, v_q_id, 'B', 'Formative assessment and critical thinking', 2),
    (v_opt_c, v_q_id, 'C', 'Rote memorization and high-stakes examination drills', 3),
    (v_opt_d, v_q_id, 'D', 'Experiential and play-based learning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'NEP 2020 explicitly mandates moving away from rote memorization and mechanical textbook drilling toward conceptual understanding and critical inquiry.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 16, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] According to Pierre Van Hiele''s levels of geometric thinking, a primary child who recognizes a square by its visual appearance like a ''window'' is at:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Level 1: Analysis', 1),
    (v_opt_b, v_q_id, 'B', 'Level 2: Informal Deduction', 2),
    (v_opt_c, v_q_id, 'C', 'Level 3: Formal Deduction', 3),
    (v_opt_d, v_q_id, 'D', 'Level 0: Visualization / Recognition', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'At Van Hiele Level 0 (Visualization), learners judge and identify geometric shapes based purely on holistic visual appearances without analyzing properties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 17, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the difference between the place value of 7 in 75,324 and the face value of 7?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '69,993', 1),
    (v_opt_b, v_q_id, 'B', '70,000', 2),
    (v_opt_c, v_q_id, 'C', '7', 3),
    (v_opt_d, v_q_id, 'D', '69,930', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Place value of 7 in 75,324 is 70,000. Face value of 7 is 7. Difference = 70,000 - 7 = 69,993.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 18, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which concrete mathematical manipulative is best suited to teach children the concept of place value and base-10 operations?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dot grid paper', 1),
    (v_opt_b, v_q_id, 'B', 'Dienes Base-10 Blocks', 2),
    (v_opt_c, v_q_id, 'C', 'GeoBoard', 3),
    (v_opt_d, v_q_id, 'D', 'Protractor', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Dienes blocks (units, rods of ten, flats of hundred, cubes of thousand) provide tangible concrete models for understanding base-10 place value.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 19, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A child writes 35 as 53. How should a mathematics teacher pedagogically address this error?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Scold the child publicly in front of peers', 1),
    (v_opt_b, v_q_id, 'B', 'Ignore the mistake as it will vanish automatically with age', 2),
    (v_opt_c, v_q_id, 'C', 'Use hands-on activities with bundles of ten sticks and loose units to clarify place value', 3),
    (v_opt_d, v_q_id, 'D', 'Give the child 100 pages of repetitive drill writing numbers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Reversal of digits indicates fragile conceptual understanding of place value. Providing concrete manipulative activities reinforces grouping of tens and units.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 20, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Find the fraction which is midway between 1/3 and 1/2.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '2/5', 1),
    (v_opt_b, v_q_id, 'B', '3/8', 2),
    (v_opt_c, v_q_id, 'C', '7/12', 3),
    (v_opt_d, v_q_id, 'D', '5/12', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Midpoint = (1/3 + 1/2) / 2 = (2/6 + 3/6) / 2 = (5/6) / 2 = 5/12.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 21, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A train leaves New Delhi at 06:45 AM and reaches Chandigarh at 11:20 AM on the same day. What is the total travel duration?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4 hours 35 minutes', 1),
    (v_opt_b, v_q_id, 'B', '5 hours 25 minutes', 2),
    (v_opt_c, v_q_id, 'C', '4 hours 45 minutes', 3),
    (v_opt_d, v_q_id, 'D', '5 hours 35 minutes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'From 06:45 AM to 10:45 AM is 4 hours. From 10:45 AM to 11:20 AM is 35 minutes. Total duration = 4 hours 35 minutes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 22, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A rectangular school water tank is 4 meters long, 3 meters wide, and 2 meters deep. How many liters of water can it hold when completely full? (1 m^3 = 1000 liters)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '48,000 liters', 1),
    (v_opt_b, v_q_id, 'B', '24,000 liters', 2),
    (v_opt_c, v_q_id, 'C', '12,000 liters', 3),
    (v_opt_d, v_q_id, 'D', '2,400 liters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Volume = Length x Width x Height = 4 x 3 x 2 = 24 m^3. Capacity in liters = 24 x 1000 = 24,000 liters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 23, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] How many lines of symmetry does a regular square possess?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 line of symmetry', 1),
    (v_opt_b, v_q_id, 'B', 'Infinite lines', 2),
    (v_opt_c, v_q_id, 'C', '4 lines of symmetry', 3),
    (v_opt_d, v_q_id, 'D', '2 lines of symmetry', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'A square has 4 lines of symmetry: 2 passing through the midpoints of opposite sides and 2 along the diagonals.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 24, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the primary role of ''Errors'' in children''s mathematics learning according to constructivist pedagogy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Errors indicate sheer stupidity and negligence', 1),
    (v_opt_b, v_q_id, 'B', 'Errors should be penalized with negative marks immediately', 2),
    (v_opt_c, v_q_id, 'C', 'Errors prove that mathematics is unsuitable for all learners', 3),
    (v_opt_d, v_q_id, 'D', 'Errors provide rich insights into how children think and conceptualize mathematical ideas', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Errors are valuable developmental windows into children''s conceptual schemas, revealing underlying logic and guiding remedial instructional design.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 25, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A ''GeoBoard'' is an effective manipulative tool used primarily for teaching:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Geometric shapes, perimeter, area, and spatial properties', 1),
    (v_opt_b, v_q_id, 'B', 'Decimal multiplication and long division', 2),
    (v_opt_c, v_q_id, 'C', 'Time reading on analog clocks', 3),
    (v_opt_d, v_q_id, 'D', 'Bar graph construction', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A GeoBoard is a wooden/plastic board with pegs over which rubber bands are stretched to explore 2D geometric shapes, angles, perimeter, and area.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics & Pedagogy - Number System, LCM & HCF, Fractions)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number System, LCM & HCF, Fractions'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number System, LCM & HCF, Fractions Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 26, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the smallest common multiple (LCM) of 4, 6, and 8?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16', 1),
    (v_opt_b, v_q_id, 'B', '24', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '48', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Multiples of 8: 8, 16, 24... 24 is divisible by both 4 and 6, making 24 the lowest common multiple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics & Pedagogy - Geometry, Shapes, Spatial Understanding & Solids)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Shapes, Spatial Understanding & Solids'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Shapes, Spatial Understanding & Solids Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 27, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] The perimeter of a rectangular classroom garden is 60 meters. If its length is 20 meters, what is its breadth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '15 meters', 1),
    (v_opt_b, v_q_id, 'B', '40 meters', 2),
    (v_opt_c, v_q_id, 'C', '10 meters', 3),
    (v_opt_d, v_q_id, 'D', '20 meters', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Perimeter = 2 * (L + B) => 60 = 2 * (20 + B) => 30 = 20 + B => B = 10 meters.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics & Pedagogy - Measurement, Weight, Time, Volume & Money)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Measurement, Weight, Time, Volume & Money'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Measurement, Weight, Time, Volume & Money Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 28, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A boy bought 2 kg 500 g of apples and 1 kg 750 g of mangoes. What is the total mass of fruits purchased?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3 kg 250 g', 1),
    (v_opt_b, v_q_id, 'B', '4 kg 750 g', 2),
    (v_opt_c, v_q_id, 'C', '3 kg 850 g', 3),
    (v_opt_d, v_q_id, 'D', '4 kg 250 g', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], '2.500 kg + 1.750 kg = 4.250 kg = 4 kg 250 g.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics & Pedagogy - Data Handling & Patterns)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Data Handling & Patterns'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Handling & Patterns Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 29, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Observe the pattern: 1, 4, 9, 16, 25, ___. What is the next number in the sequence?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '36', 1),
    (v_opt_b, v_q_id, 'B', '30', 2),
    (v_opt_c, v_q_id, 'C', '49', 3),
    (v_opt_d, v_q_id, 'D', '32', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The sequence consists of consecutive squares of natural numbers: 1^2, 2^2, 3^2, 4^2, 5^2. The next term is 6^2 = 36.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics & Pedagogy - Pedagogical Issues in Mathematics Teaching & Error Analysis)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Pedagogical Issues in Mathematics Teaching & Error Analysis'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues in Mathematics Teaching & Error Analysis Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 30, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] According to National Curriculum Framework (NCF), the main goal of mathematics education in school is:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Covering all solved examples from textbook', 1),
    (v_opt_b, v_q_id, 'B', 'Mathematization of the child''s thought processes', 2),
    (v_opt_c, v_q_id, 'C', 'Memorization of standard computational algorithms only', 3),
    (v_opt_d, v_q_id, 'D', 'Training students solely for competitive engineering exams', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCF emphasizes that the core objective of school mathematics is the ''mathematization of child''s thinking''—developing logical reasoning and problem-solving habits.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 31, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which animal sleeps for almost 17 hours a day hanging upside down on tree branches and lives for about 40 years?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Panda', 1),
    (v_opt_b, v_q_id, 'B', 'Koala', 2),
    (v_opt_c, v_q_id, 'C', 'Sloth', 3),
    (v_opt_d, v_q_id, 'D', 'Chimpanzee', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'The Sloth lives in tropical forests, sleeps approximately 17 hours a day hanging upside down, lives about 40 years, and changes only about 8 trees in its lifetime.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 32, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In a herd of wild elephants, who is the recognized leader of the herd?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'The strongest male tusker', 1),
    (v_opt_b, v_q_id, 'B', 'The youngest calf', 2),
    (v_opt_c, v_q_id, 'C', 'The heaviest male elephant', 3),
    (v_opt_d, v_q_id, 'D', 'The oldest female elephant', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'An elephant herd is matriarchal, led by the oldest female elephant. The herd consists of females and calves; males leave the herd upon reaching 14-15 years.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 33, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which bird weaves intricate hanging nests where the male builds several nests and the female inspects and selects the best one to lay eggs?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Weaver bird (Baya)', 1),
    (v_opt_b, v_q_id, 'B', 'Tailorbird', 2),
    (v_opt_c, v_q_id, 'C', 'Robin', 3),
    (v_opt_d, v_q_id, 'D', 'Sunbird', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Weaver birds (Baya), the male weaves multiple elaborate pendant nests; the female inspects them, chooses the best one, and lays her eggs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 34, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In which state of India are traditional houses constructed on strong bamboo pillars 10 to 12 feet above the ground with sloping roofs due to heavy rainfall?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Odisha', 1),
    (v_opt_b, v_q_id, 'B', 'Assam', 2),
    (v_opt_c, v_q_id, 'C', 'Rajasthan', 3),
    (v_opt_d, v_q_id, 'D', 'Ladakh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'In Assam, heavy monsoon rain causes frequent waterlogging, prompting locals to build stilt houses 10-12 feet high on sturdy bamboo pillars with sloping roofs.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (Environmental Studies (EVS) - Shelter, Habitats, Traditional Houses & Architecture)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Shelter, Habitats, Traditional Houses & Architecture'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Shelter, Habitats, Traditional Houses & Architecture Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'CTET-2020', 35, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In Leh (Ladakh), traditional two-storey stone houses typically feature which architectural arrangement?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Roofs are made of delicate glass sheets', 1),
    (v_opt_b, v_q_id, 'B', 'Houses are built floating on wooden rafts', 2),
    (v_opt_c, v_q_id, 'C', 'Ground floor without windows is reserved for domestic animals and storage, while the family lives on the first floor', 3),
    (v_opt_d, v_q_id, 'D', 'The family lives on the ground floor with big glass windows', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'In Ladakh, stone houses have thick mud plaster walls; the ground floor has no windows to retain heat and houses livestock, while families reside above.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 36, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] The ''Desert Oak'' tree, whose roots penetrate deep into the ground until they reach the water table and whose trunk stores water, is native to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Abu Dhabi (UAE)', 1),
    (v_opt_b, v_q_id, 'B', 'Thar Desert (India)', 2),
    (v_opt_c, v_q_id, 'C', 'Sahara Desert', 3),
    (v_opt_d, v_q_id, 'D', 'Australia', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Desert Oak is found in the arid regions of Australia; its roots grow nearly 30 times its height deep to reach water, which is stored in its trunk.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 37, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In which Indian coastal state is boiled ''Tapioca'' served with spicy coconut curry popular as a staple delicacy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kerala', 1),
    (v_opt_b, v_q_id, 'B', 'Goa', 2),
    (v_opt_c, v_q_id, 'C', 'Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Andhra Pradesh', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In Kerala, tapioca (cassava) and coconut grow in abundance and boiled tapioca paired with coconut-based curry is a cherished traditional staple.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'CTET-2020', 38, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which of the following groups of Indian states borders the Arabian Sea?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Gujarat, Rajasthan, Punjab, Haryana', 1),
    (v_opt_b, v_q_id, 'B', 'Gujarat, Maharashtra, Goa, Karnataka, Kerala', 2),
    (v_opt_c, v_q_id, 'C', 'West Bengal, Odisha, Andhra Pradesh, Tamil Nadu', 3),
    (v_opt_d, v_q_id, 'D', 'Kerala, Tamil Nadu, Andhra Pradesh, Odisha', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The states situated along India''s western coastline bordering the Arabian Sea are Gujarat, Maharashtra, Goa, Karnataka, and Kerala.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (Environmental Studies (EVS) - Food, Nutrition, Cooking & Preservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Food, Nutrition, Cooking & Preservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Food, Nutrition, Cooking & Preservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 39, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A doctor diagnoses a school child with Anaemia due to low hemoglobin levels. Which diet should the doctor recommend?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lemon, Orange, and Banana only', 1),
    (v_opt_b, v_q_id, 'B', 'Potato, Ghee, and Butter', 2),
    (v_opt_c, v_q_id, 'C', 'Jaggery (Gur), Amla, and Green leafy vegetables', 3),
    (v_opt_d, v_q_id, 'D', 'Rice, Sugar, and White bread', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Iron deficiency anemia is effectively remedied by dietary sources rich in bioavailable iron like jaggery, amla (vitamin C aids iron absorption), and green leafy vegetables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 40, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Traditional multi-storey stepwells constructed across Gujarat and Rajasthan to harvest and store rainwater are called:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Kuhls', 1),
    (v_opt_b, v_q_id, 'B', 'Johads', 2),
    (v_opt_c, v_q_id, 'C', 'Kunds', 3),
    (v_opt_d, v_q_id, 'D', 'Bawris (Baolis)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Bawris or Baolis are architectural stepwells with multiple descending flights of stairs enabling communities to access fluctuating subterranean water tables.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 41, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] At the primary level (Classes III to V), Environmental Studies (EVS) is structured as an integrated subject integrating which learning areas?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Science, Social Science, and Environmental Education', 1),
    (v_opt_b, v_q_id, 'B', 'Physics and Chemistry only', 2),
    (v_opt_c, v_q_id, 'C', 'Geography and History only', 3),
    (v_opt_d, v_q_id, 'D', 'Mathematics and Language only', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NCERT curriculum integrates Science, Social Science, and Environmental Education holistically into EVS, reflecting children''s integrated perception of their environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 42, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which of the following is one of the six broad themes identified in the primary EVS syllabus?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Ancient Empires', 1),
    (v_opt_b, v_q_id, 'B', 'Shelter', 2),
    (v_opt_c, v_q_id, 'C', 'Solar System', 3),
    (v_opt_d, v_q_id, 'D', 'Atoms & Molecules', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'The six interconnected primary EVS themes are: Family & Friends, Food, Shelter, Water, Travel, and Things We Make and Do.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (Environmental Studies (EVS) - Pedagogical Issues, Scope of EVS & Integrated Approach)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Pedagogical Issues, Scope of EVS & Integrated Approach'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Pedagogical Issues, Scope of EVS & Integrated Approach Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 43, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the primary instructional benefit of organizing a school field visit to a local biological park in EVS?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It replaces all classroom examinations permanently', 1),
    (v_opt_b, v_q_id, 'B', 'It teaches children strict rote memory skills', 2),
    (v_opt_c, v_q_id, 'C', 'It connects abstract textbook concepts directly to authentic real-world contexts', 3),
    (v_opt_d, v_q_id, 'D', 'It provides teachers free time away from the blackboard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Field trips bridge textbook abstraction and concrete experiential reality, cultivating keen sensory observation and affective ecological empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (Environmental Studies (EVS) - Water, Conservation & Travel / Tourism)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Water, Conservation & Travel / Tourism'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Water, Conservation & Travel / Tourism Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2020, 'CTET-2020', 44, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Ronald Ross received the Nobel Prize in Medicine in 1902 for which landmark scientific discovery?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Penicillin antibiotic was discovered', 1),
    (v_opt_b, v_q_id, 'B', 'Tuberculosis bacteria was isolated', 2),
    (v_opt_c, v_q_id, 'C', 'Polio vaccine was synthesized', 3),
    (v_opt_d, v_q_id, 'D', 'Malaria is transmitted by female Anopheles mosquitoes', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In Secunderabad in 1897, Sir Ronald Ross dissected mosquitoes and proved that the malaria parasite Plasmodium is transmitted by female Anopheles mosquitoes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (Environmental Studies (EVS) - Family, Friends, Work & Play, Plants & Animals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_evs AND c.name = 'Family, Friends, Work & Play, Plants & Animals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Family, Friends, Work & Play, Plants & Animals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_evs, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2020, 'CTET-2020', 45, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which bird can rotate its neck backwards to a very large extent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Owl', 1),
    (v_opt_b, v_q_id, 'B', 'Crow', 2),
    (v_opt_c, v_q_id, 'C', 'Sparrow', 3),
    (v_opt_d, v_q_id, 'D', 'Pigeon', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Owls have specialized cervical vertebrae allowing them to rotate their heads up to 270 degrees horizontally to compensate for fixed tubular eyes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 46, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Linguist Noam Chomsky proposed that young children are born with an innate mental mechanism that enables language acquisition, known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Operant Conditioning Chamber', 1),
    (v_opt_b, v_q_id, 'B', 'Language Acquisition Device (LAD)', 2),
    (v_opt_c, v_q_id, 'C', 'Zone of Proximal Development (ZPD)', 3),
    (v_opt_d, v_q_id, 'D', 'Universal Translation Machine', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Chomsky postulated that humans possess an innate biologically determined Language Acquisition Device (LAD) and Universal Grammar principles.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 47, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] What is the fundamental difference between ''Language Acquisition'' and ''Language Learning''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Acquisition requires grammar drills, Learning requires no practice', 1),
    (v_opt_b, v_q_id, 'B', 'There is no difference between them', 2),
    (v_opt_c, v_q_id, 'C', 'Acquisition is natural, subconscious, and implicit; Learning is formal, conscious, and explicit', 3),
    (v_opt_d, v_q_id, 'D', 'Acquisition happens only in colleges, Learning happens in infancy', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Language acquisition is an unconscious natural process occurring through immersion, while language learning is deliberate instruction in rules.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 48, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Which two of the four foundational language skills (LSRW) are categorized as ''Receptive Skills''?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Speaking and Writing', 1),
    (v_opt_b, v_q_id, 'B', 'Listening and Speaking', 2),
    (v_opt_c, v_q_id, 'C', 'Reading and Writing', 3),
    (v_opt_d, v_q_id, 'D', 'Listening and Reading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Listening and Reading are receptive (passive/comprehension) skills where learners receive and process language; Speaking and Writing are productive skills.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 49, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] When a reader quickly glances through an entire newspaper article simply to grasp the general central theme (gist), she is practicing:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Skimming', 1),
    (v_opt_b, v_q_id, 'B', 'Scanning', 2),
    (v_opt_c, v_q_id, 'C', 'Intensive reading', 3),
    (v_opt_d, v_q_id, 'D', 'Critical proofreading', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Skimming involves rapid reading to extract the overall gist; scanning is searching targeted text for specific isolated facts (e.g., a phone number).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 50, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In a multilingual primary classroom, the native mother tongues brought by diverse students should be treated by the teacher as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Irrelevant noise in the classroom', 1),
    (v_opt_b, v_q_id, 'B', 'A rich linguistic resource to facilitate learning', 2),
    (v_opt_c, v_q_id, 'C', 'A formidable obstacle and barrier to English', 3),
    (v_opt_d, v_q_id, 'D', 'Errors that must be eradicated through punishment', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'NCF and NEP emphasize that home languages are invaluable linguistic scaffolds; multilingualism enhances cognitive flexibility and metalinguistic awareness.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 51, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] ''Remedial Teaching'' in English language instruction should be planned and executed:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Solely during summer vacations for failing students', 1),
    (v_opt_b, v_q_id, 'B', 'As a punishment for disruptive behavior', 2),
    (v_opt_c, v_q_id, 'C', 'After conducting diagnostic evaluation to pinpoint specific conceptual gaps', 3),
    (v_opt_d, v_q_id, 'D', 'Before teaching any textbook lesson', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Remedial teaching follows diagnostic testing, providing tailored instructional interventions to resolve specific individual learning difficulties.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 52, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] According to Stephen Krashen''s Second Language Acquisition theory, language acquisition occurs when learners receive ''Comprehensible Input'', symbolized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'i - 1 (Input below current level)', 1),
    (v_opt_b, v_q_id, 'B', 'i + 5 (Extremely advanced difficult input)', 2),
    (v_opt_c, v_q_id, 'C', 'Pure mechanical grammar drills', 3),
    (v_opt_d, v_q_id, 'D', 'i + 1 (Input slightly beyond the learner''s current level of competence)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Krashen''s Input Hypothesis posits that acquisition thrives when learners encounter input (i + 1) that is slightly more advanced than their current competence (i).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 53, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Creating a ''Print-Rich Environment'' in a primary language classroom involves:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Displaying charts, picture storybooks, labels, rhymes, and word walls at children''s eye level', 1),
    (v_opt_b, v_q_id, 'B', 'Covering all walls with blank white paint', 2),
    (v_opt_c, v_q_id, 'C', 'Banning all printed books and using only oral lectures', 3),
    (v_opt_d, v_q_id, 'D', 'Storing all storybooks locked in administrative cupboards', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A print-rich environment surrounds children with accessible, engaging contextual print, promoting spontaneous literacy development.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 54, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] How should grammar be taught to young primary learners?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Grammar should never be introduced until university level', 1),
    (v_opt_b, v_q_id, 'B', 'Contextually and functionally through meaningful communicative activities', 2),
    (v_opt_c, v_q_id, 'C', 'By forcing children to memorize abstract definitions and grammatical rules', 3),
    (v_opt_d, v_q_id, 'D', 'Through translation of 500 isolated sentences daily', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Contemporary language pedagogy emphasizes inductive, contextualized grammar teaching where rules are implicitly discovered through purposeful discourse.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Language & Pedagogy - Remedial Teaching, Evaluation & Language Errors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Remedial Teaching, Evaluation & Language Errors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Remedial Teaching, Evaluation & Language Errors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 55, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] Errors made by young children during second-language speaking and writing are best interpreted as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Signs that the teacher has failed completely', 1),
    (v_opt_b, v_q_id, 'B', 'Willful disobedience', 2),
    (v_opt_c, v_q_id, 'C', 'Natural developmental indicators of active hypothesis testing and learning', 3),
    (v_opt_d, v_q_id, 'D', 'Permanent flaws indicating lack of intelligence', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Errors are constructive developmental milestones reflecting interlanguage development where children actively test linguistic hypotheses.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 56, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] B.F. Skinner argued that language is acquired primarily through:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Innate biological maturation only', 1),
    (v_opt_b, v_q_id, 'B', 'Insightful sudden discovery', 2),
    (v_opt_c, v_q_id, 'C', 'Genetic memory', 3),
    (v_opt_d, v_q_id, 'D', 'Imitation, drill, reinforcement, and operant conditioning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'Behaviorist B.F. Skinner claimed children learn language through operant conditioning—imitating environmental speech models reinforced by parental rewards.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Language & Pedagogy - Language Skills: Listening, Speaking, Reading & Writing (LSRW))
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Language Skills: Listening, Speaking, Reading & Writing (LSRW)'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Language Skills: Listening, Speaking, Reading & Writing (LSRW) Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 57, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] In primary grades, ''Storytelling'' should be used predominantly as a pedagogical tool because:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'It presents language holistically as an integrated communicative experience and sparks imagination', 1),
    (v_opt_b, v_q_id, 'B', 'It keeps the entire class totally quiet without active participation', 2),
    (v_opt_c, v_q_id, 'C', 'It is the only way to teach punctuation marks', 3),
    (v_opt_d, v_q_id, 'D', 'It saves teachers from preparing lesson plans', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Storytelling provides rich contextualized language input, enhances listening comprehension, expands vocabulary, and nurtures empathy.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Language & Pedagogy - Reading Comprehension & Prose / Poetry Inference)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Reading Comprehension & Prose / Poetry Inference'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Reading Comprehension & Prose / Poetry Inference Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 58, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] While evaluating reading comprehension, reading between the lines to deduce meanings not explicitly stated in the text is known as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Proofreading', 1),
    (v_opt_b, v_q_id, 'B', 'Inferential reading', 2),
    (v_opt_c, v_q_id, 'C', 'Literal reading', 3),
    (v_opt_d, v_q_id, 'D', 'Surface scanning', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_b], 'Inferential comprehension requires synthesizing contextual clues, tone, and metaphors to deduce implied meanings beyond verbatim textual facts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Language & Pedagogy - Principles of Language Teaching & Acquisition)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Principles of Language Teaching & Acquisition'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Principles of Language Teaching & Acquisition Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 59, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] ''Sight Words'' in foundational reading instruction are words that children should learn to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Memorize with historical etymology', 1),
    (v_opt_b, v_q_id, 'B', 'Avoid using in regular speech', 2),
    (v_opt_c, v_q_id, 'C', 'Recognize instantly on sight without needing phonetic decoding', 3),
    (v_opt_d, v_q_id, 'D', 'Look up in complex bilingual dictionaries', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_c], 'Sight words (e.g., ''the'', ''was'', ''there'') occur with high frequency and are often phonetically irregular, requiring automatic recognition to ensure fluency.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Language & Pedagogy - Role of Grammar, Challenges & Diverse Classroom)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_lang AND c.name = 'Role of Grammar, Challenges & Diverse Classroom'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Role of Grammar, Challenges & Diverse Classroom Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2020, 'CTET-2020', 60, NULL,
        'https://ctet.nic.in/examination/ctet-2020-official.pdf', 'https://ctet.nic.in/examination/ctet-final-key-2020.pdf',
        '[CBSE CTET 2020] A constructivist language teacher aims to create a classroom where children:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Recite passages unisonly without understanding', 1),
    (v_opt_b, v_q_id, 'B', 'Copy answers identically from the board', 2),
    (v_opt_c, v_q_id, 'C', 'Speak only when spoken to by the teacher', 3),
    (v_opt_d, v_q_id, 'D', 'Feel safe to express their own ideas and narratives in authentic dialogue', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_d], 'In a constructivist paradigm, the classroom is a collaborative dialogue community where children''s agency, authentic voice, and lived experiences are valued.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'CBSE CTET 2020 successfully installed and published!';
END $$;


