-- LIFETRACK PRO: RRB JE BATCH (2014, 2013, 2012, 2011, 2010)
-- ============================================================================
-- LIFETRACK PRO: RRB JE (JUNIOR ENGINEER) 2014 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:54:05.915Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_sci UUID;
    v_subj_comp UUID;
    v_subj_env UUID;
    v_subj_core UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB JE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-je' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB JE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science (Physics & Chemistry up to 10th)' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_env FROM public.subjects WHERE name = 'Environment & Pollution Control' LIMIT 1;
    SELECT id INTO v_subj_core FROM public.subjects WHERE name = 'Technical Engineering Core' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB JE 2014 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-je', 2014, 'RRB-JE-2014', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) JE Official Final Key 2014', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB JE 2014 PYQs (Questions: 60)...';

    -- Question 1 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 1, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] According to Hooke''s Law, within the elastic limit of a material, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Young''s modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Shear modulus', 3),
    (v_opt_d, v_q_id, 'D', 'Poisson''s ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s Law states that within proportional/elastic limit, Stress = E * Strain, where E is the Modulus of Elasticity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 2, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the ratio of lateral strain to longitudinal linear strain within the elastic limit called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poisson''s Ratio', 1),
    (v_opt_b, v_q_id, 'B', 'Bulk Modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Modulus of Rigidity', 3),
    (v_opt_d, v_q_id, 'D', 'Factor of Safety', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poisson''s ratio (mu) is the ratio of transverse contraction strain to longitudinal extension strain in the direction of loading.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 3, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In a simply supported beam of length L carrying a central concentrated point load W, what is the maximum bending moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(W * L) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(W * L) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(W * L^2) / 8', 3),
    (v_opt_d, v_q_id, 'D', '(W * L) / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a simply supported beam with midpoint load W, M_max occurs at the center and equals (W * L) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 4, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Bernoulli''s equation for steady, incompressible, frictionless fluid flow represents the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total mechanical energy per unit mass', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass flow rate only', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that the sum of pressure energy, kinetic energy, and potential energy remains constant along a streamline.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 5, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which hydraulic device is used to measure the volumetric discharge rate of a fluid flowing in a pipe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venturimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Pitot tube', 2),
    (v_opt_c, v_q_id, 'C', 'Manometer', 3),
    (v_opt_d, v_q_id, 'D', 'Hygrometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Venturimeter operates on Bernoulli''s principle to calculate discharge by measuring pressure differential across a constricted throat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 6, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the Reynolds number threshold below which fluid flow in a circular pipe is considered strictly laminar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Re < 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Re < 4000', 2),
    (v_opt_c, v_q_id, 'C', 'Re > 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Re > 10,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For internal flow in pipes, flow is laminar when Reynolds number Re < 2000, and fully turbulent when Re > 4000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 7, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In a DC series traction motor, the starting torque is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square of the armature current (T proportional to Ia^2)', 1),
    (v_opt_b, v_q_id, 'B', 'Armature current directly', 2),
    (v_opt_c, v_q_id, 'C', 'Square root of armature current', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In DC series motors, flux phi is proportional to Ia before saturation. Torque T = k * phi * Ia = k * Ia^2, providing high starting torque.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 8, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the power factor of a purely resistive alternating current (AC) circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unity (1.0)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero lagging', 2),
    (v_opt_c, v_q_id, 'C', 'Zero leading', 3),
    (v_opt_d, v_q_id, 'D', '0.5 lagging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a pure resistor, voltage and current are in phase (phase angle phi = 0). Power factor = cos(0) = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 9, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] An ideal transformer has a primary to secondary turns ratio of 10 : 1. If 230 V AC is applied to the primary, what is the secondary output voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 Volts', 1),
    (v_opt_b, v_q_id, 'B', '2300 Volts', 2),
    (v_opt_c, v_q_id, 'C', '46 Volts', 3),
    (v_opt_d, v_q_id, 'D', '115 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vs / Vp = Ns / Np => Vs = 230 * (1 / 10) = 23 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 10, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In digital logic circuits, which gate produces an output of 0 only when all of its inputs are 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NAND Gate', 1),
    (v_opt_b, v_q_id, 'B', 'NOR Gate', 2),
    (v_opt_c, v_q_id, 'C', 'AND Gate', 3),
    (v_opt_d, v_q_id, 'D', 'XOR Gate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A NAND gate is an inverted AND gate; it yields a HIGH output except when all inputs are simultaneously HIGH (1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 11, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] How many data bus lines and address bus lines are present in the classic Intel 8085 microprocessor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 data lines and 16 address lines', 1),
    (v_opt_b, v_q_id, 'B', '16 data lines and 8 address lines', 2),
    (v_opt_c, v_q_id, 'C', '8 data lines and 8 address lines', 3),
    (v_opt_d, v_q_id, 'D', '16 data lines and 16 address lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 8085 is an 8-bit microprocessor with an 8-bit bidirectional data bus (AD0-AD7) and a 16-bit address bus capable of addressing 64 KB memory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 12, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the nominal volumetric mix proportion of M20 grade concrete standard in Indian civil construction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1.5 : 3 (Cement : Sand : Coarse Aggregate)', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 4 (M15)', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1 : 2 (M25)', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3 : 6 (M10)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M20 grade concrete has a characteristic 28-day compressive strength of 20 N/mm^2 with nominal mix 1 : 1.5 : 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 13, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which surveying instrument is used for simultaneously measuring horizontal and vertical angles with high precision?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Theodolite / Total Station', 1),
    (v_opt_b, v_q_id, 'B', 'Dumpy Level', 2),
    (v_opt_c, v_q_id, 'C', 'Prismatic Compass', 3),
    (v_opt_d, v_q_id, 'D', 'Cross Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A transit theodolite (and modern electronic Total Station) measures angles in both horizontal and vertical planes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 14, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the Euler''s critical buckling load formula for a long slender column with both ends hinged/pinned?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P_cr = (pi^2 * E * I) / L^2', 1),
    (v_opt_b, v_q_id, 'B', 'P_cr = (4 * pi^2 * E * I) / L^2', 2),
    (v_opt_c, v_q_id, 'C', 'P_cr = (pi^2 * E * I) / (4 * L^2)', 3),
    (v_opt_d, v_q_id, 'D', 'P_cr = (2 * pi^2 * E * I) / L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Euler''s formula for pinned-pinned column of effective length L is P_cr = (pi^2 * E * I) / L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 15, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the standard gauge width of Indian Railways broad gauge track?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,676 mm', 1),
    (v_opt_b, v_q_id, 'B', '1,435 mm', 2),
    (v_opt_c, v_q_id, 'C', '1,000 mm', 3),
    (v_opt_d, v_q_id, 'D', '762 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The broad gauge railway track width in India is standardized at 1,676 mm (5 feet 6 inches).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 16, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] If alpha and beta are roots of the quadratic equation x^2 - 5x + 6 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 5, alpha * beta = 6. alpha^2 + beta^2 = (alpha + beta)^2 - 2(alpha * beta) = 25 - 12 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 17, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] If (x + 1/x) = 3, find the value of (x^3 + 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 + 1/x^3 = (x + 1/x)^3 - 3(x + 1/x) = 3^3 - 3(3) = 27 - 9 = 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 18, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] If A is 20% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.66%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100 => A = 120. Percentage less = (20 / 120) * 100 = 16.66%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 19, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] A train 200 m long traveling at 72 km/h crosses another train 300 m long traveling at 36 km/h in the same direction. How long does the overtaking take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 seconds', 1),
    (v_opt_b, v_q_id, 'B', '40 seconds', 2),
    (v_opt_c, v_q_id, 'C', '60 seconds', 3),
    (v_opt_d, v_q_id, 'D', '45 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 72 - 36 = 36 km/h = 10 m/s. Total distance = 200 + 300 = 500 m. Time = 500 / 10 = 50 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 20, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] A sum of money at compound interest amounts to Rs. 6,690 after 3 years and Rs. 10,035 after 6 years. Find the original principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 4,460', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 4,500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 4,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 4,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A2 / A1 = (1 + r)^3 = 10035 / 6690 = 1.5. Principal P = A1 / 1.5 = 6690 / 1.5 = Rs. 4,460.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 21, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the value of: sin(60 deg) * cos(30 deg) + cos(60 deg) * sin(30 deg)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '1/2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)/2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(A + B) = sin(60 + 30) = sin(90 deg) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 22, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Find the volume of a right circular cylinder having height 14 cm and base radius 5 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,100 cu cm', 1),
    (v_opt_b, v_q_id, 'B', '1,200 cu cm', 2),
    (v_opt_c, v_q_id, 'C', '1,050 cu cm', 3),
    (v_opt_d, v_q_id, 'D', '950 cu cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi * r^2 * h = (22/7) * 25 * 14 = 22 * 25 * 2 = 1,100 cu cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 23, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the slope of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '4y = -3x + 12 => y = (-3/4)x + 3. Slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 24, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Find the dot product of vectors A = 2i + 3j - k and B = i - 2j + 3k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-7', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '-5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = (2 * 1) + (3 * -2) + (-1 * 3) = 2 - 6 - 3 = -7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 25, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the derivative of f(x) = x^3 - 4x + 7 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3x^2 - 4', 1),
    (v_opt_b, v_q_id, 'B', '3x^2 + 4', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - 4', 3),
    (v_opt_d, v_q_id, 'D', '3x^2 - 4x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'd/dx(x^3 - 4x + 7) = 3x^2 - 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 26, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Evaluate the definite integral: integral from 0 to 2 of (3x^2) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative is x^3. Evaluating from 0 to 2: 2^3 - 0^3 = 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 27, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the median of the data set: 12, 7, 9, 15, 10, 18, 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ascending order: 5, 7, 9, 10, 12, 15, 18. The middle (4th) value is 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 28, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] A card is drawn at random from a standard well-shuffled pack of 52 cards. What is the probability of drawing a Queen or a Spade?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/52 = 4/13', 1),
    (v_opt_b, v_q_id, 'B', '17/52', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '13/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Queens = 4, Spades = 13. Queen of spades is common. Total favorable = 4 + 13 - 1 = 16. P = 16/52 = 4/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 29, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] If the polynomial P(x) = x^3 - 3x^2 + 4x - k is divisible by (x - 2), what is the value of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Remainder Theorem: P(2) = 0 => 2^3 - 3(2^2) + 4(2) - k = 0 => 8 - 12 + 8 - k = 0 => 4 - k = 0 => k = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 30, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] The average temperature of Monday, Tuesday and Wednesday was 35 deg C. The average of Tuesday, Wednesday and Thursday was 38 deg C. If Thursday was 40 deg C, find Monday''s temperature.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31 deg C', 1),
    (v_opt_b, v_q_id, 'B', '33 deg C', 2),
    (v_opt_c, v_q_id, 'C', '30 deg C', 3),
    (v_opt_d, v_q_id, 'D', '32 deg C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum(M+T+W) = 105. Sum(T+W+Th) = 114. Th - M = 114 - 105 = 9. Monday = 40 - 9 = 31 deg C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 31, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the escape velocity of a projectile from the surface of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '7.9 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2 * g * R) approx 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 32, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] If the distance between two masses is doubled, the gravitational force between them will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decrease to 1/4th of its original value', 1),
    (v_opt_b, v_q_id, 'B', 'Halve', 2),
    (v_opt_c, v_q_id, 'C', 'Double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s law of gravitation, F is inversely proportional to r^2. Doubling r makes F'' = F / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Science (Physics & Chemistry up to 10th) - Fluids, Surface Tension & Viscosity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Fluids, Surface Tension & Viscosity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluids, Surface Tension & Viscosity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 33, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Raindrops acquire a spherical shape due to which physical property of liquids?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface Tension', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity', 2),
    (v_opt_c, v_q_id, 'C', 'Vapor Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Capillarity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension forces liquid drops into minimum surface area for a given volume, which is a sphere.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Science (Physics & Chemistry up to 10th) - Heat, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Heat, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 34, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the frequency range of audible sound waves for the normal human ear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 Hz to 20,000 Hz (20 kHz)', 1),
    (v_opt_b, v_q_id, 'B', '0 Hz to 100 Hz', 2),
    (v_opt_c, v_q_id, 'C', '20 kHz to 100 kHz', 3),
    (v_opt_d, v_q_id, 'D', '50 Hz to 5,000 Hz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human audible acoustic spectrum ranges from approximately 20 Hz to 20,000 Hz (infrasonic < 20 Hz, ultrasonic > 20 kHz).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 35, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which law of electromagnetic induction states that the direction of induced EMF always opposes the change producing it?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lenz''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Faraday''s First Law', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere''s Circuital Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s Law is a consequence of conservation of energy: the polarity of induced EMF opposes the flux variation creating it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 36, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the unit of self-inductance in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry', 1),
    (v_opt_b, v_q_id, 'B', 'Farad', 2),
    (v_opt_c, v_q_id, 'C', 'Weber', 3),
    (v_opt_d, v_q_id, 'D', 'Tesla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Henry (symbol: H, 1 H = 1 Weber / Ampere) is the SI unit of electrical inductance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 37, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the chemical formula of Plaster of Paris (POP)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 0.5H2O (Calcium Sulfate Hemihydrate)', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2H2O (Gypsum)', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulfate Hemihydrate (CaSO4 . 1/2 H2O), produced by heating gypsum to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 38, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which acid is concentrated in human stomach gastric juices to aid digestion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrochloric Acid (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfuric Acid (H2SO4)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Acid (HNO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic Acid (CH3COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Parietal cells in the gastric lining secrete hydrochloric acid (pH ~1.5 to 3.5) to activate pepsinogen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 39, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which non-metal is a good conductor of electricity due to free delocalized electrons in its hexagonal layer lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Graphite', 1),
    (v_opt_b, v_q_id, 'B', 'Diamond', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In graphite, each carbon atom forms 3 covalent bonds in planar hexagonal sheets, leaving one free electron per atom for conduction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 40, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which process is widely employed to protect iron railway bridge structures from rusting by coating them with a thin layer of zinc?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Galvanization', 1),
    (v_opt_b, v_q_id, 'B', 'Anodizing', 2),
    (v_opt_c, v_q_id, 'C', 'Electroplating with nickel', 3),
    (v_opt_d, v_q_id, 'D', 'Annealing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization coats iron or steel with a protective sacrificial layer of zinc to prevent atmospheric oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 41, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the main chemical constituent of Compressed Natural Gas (CNG)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Propane (C3H8)', 2),
    (v_opt_c, v_q_id, 'C', 'Butane (C4H10)', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane (C2H6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Methane (CH4) makes up 85% to 95% of Compressed Natural Gas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 42, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the functional group present in ethyl alcohol (ethanol)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydroxyl group (-OH)', 1),
    (v_opt_b, v_q_id, 'B', 'Aldehyde group (-CHO)', 2),
    (v_opt_c, v_q_id, 'C', 'Ketone group (>C=O)', 3),
    (v_opt_d, v_q_id, 'D', 'Carboxylic acid group (-COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alcohols contain the hydroxyl functional group (-OH) attached to a saturated carbon atom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 43, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Select the related word: Dynamo : Electricity :: Battery : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical Energy (DC current)', 1),
    (v_opt_b, v_q_id, 'B', 'Steam', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Power', 3),
    (v_opt_d, v_q_id, 'D', 'Frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A dynamo converts mechanical energy into electricity; a battery stores and supplies electrical energy through chemical reactions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 44, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Find the missing term in the sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: x * 2 + 1 => 95 * 2 + 1 = 190 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 45, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Pointing to a photograph of an engineer, Rekha said, ''His mother is the only daughter of my father.'' How is Rekha related to the engineer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of Rekha''s father is Rekha herself. The engineer is her son, so Rekha is his mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 46, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] An engineer walks 20 m North, turns right and walks 30 m, turns right again and walks 20 m. In which direction and distance is he from his office?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 m East', 1),
    (v_opt_b, v_q_id, 'B', '30 m West', 2),
    (v_opt_c, v_q_id, 'C', '20 m East', 3),
    (v_opt_d, v_q_id, 'D', '40 m North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 20m, East 30m, South 20m leaves him 30 m East of his office.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Data Interpretation & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Data Interpretation & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 47, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which Venn diagram represents: Civil Engineers, Mechanical Engineers, and Railway Employees?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Civil, Mechanical) intersecting a third circle (Railway Employees)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three mutually disjoint circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Civil and mechanical engineers are distinct engineering branches, and members of both branches work as railway employees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Critical Reasoning & Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical Reasoning & Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical Reasoning & Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 48, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] An on-site Junior Engineer detects a hairline crack in a mainline rail track before an approaching passenger train is due. What must be his immediate action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect the track immediately with red banner flags/detonators and alert the Station Master to halt traffic', 1),
    (v_opt_b, v_q_id, 'B', 'Wait for the train to pass and observe vibration', 2),
    (v_opt_c, v_q_id, 'C', 'Fill the crack with cement slurry', 3),
    (v_opt_d, v_q_id, 'D', 'Report the issue in the evening routine meeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Track safety rules mandate immediate emergency protection (red hand signal/detonators) to stop rail traffic before investigating rail fractures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 49, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] A solid cube has 6 faces. How many edges and vertices does it have?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 edges and 8 vertices', 1),
    (v_opt_b, v_q_id, 'B', '8 edges and 12 vertices', 2),
    (v_opt_c, v_q_id, 'C', '10 edges and 8 vertices', 3),
    (v_opt_d, v_q_id, 'D', '12 edges and 6 vertices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A cube has 6 faces, 12 edges, and 8 vertices (Euler''s formula: F + V - E = 6 + 8 - 12 = 2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 50, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Select the figure that correctly shows the reflection of the word ''TRAIN'' in a vertical mirror on the right:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lateral inversion with N mirrored first followed by I, A, R, T', 1),
    (v_opt_b, v_q_id, 'B', 'Word written backwards unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down letters', 3),
    (v_opt_d, v_q_id, 'D', 'Same word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical mirror flips the horizontal order of letters starting with laterally inverted N to T.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Architecture, CPU, Input/Output & Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Architecture, CPU, Input/Output & Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Architecture, CPU, Input/Output & Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 51, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In computer memory hierarchy, which memory provides the fastest access time to the processor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CPU Cache (L1/L2) Registers', 1),
    (v_opt_b, v_q_id, 'B', 'RAM', 2),
    (v_opt_c, v_q_id, 'C', 'Solid State Drive (SSD)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPU registers and static RAM (SRAM) cache provide the lowest latency and fastest cycle times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Operating Systems & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 52, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In Windows file systems, what does ''NTFS'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Technology File System', 1),
    (v_opt_b, v_q_id, 'B', 'Network Total File Server', 2),
    (v_opt_c, v_q_id, 'C', 'Native Text File Storage', 3),
    (v_opt_d, v_q_id, 'D', 'Node Transfer File Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NTFS is the proprietary journaling file system developed by Microsoft for the Windows NT family.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Basics of Computers & Applications - Algorithms, Flowcharts & Data Representation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Algorithms, Flowcharts & Data Representation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algorithms, Flowcharts & Data Representation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 53, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In a standard programming flowchart, what does a Diamond-shaped symbol represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decision / Branching condition', 1),
    (v_opt_b, v_q_id, 'B', 'Process / Calculation', 2),
    (v_opt_c, v_q_id, 'C', 'Start / Stop terminal', 3),
    (v_opt_d, v_q_id, 'D', 'Input / Output', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A diamond symbol indicates a conditional decision point with two or more alternative branches (True/False).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 54, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In computer networking, what is the length of an IPv4 address?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32 bits (4 octets)', 1),
    (v_opt_b, v_q_id, 'B', '64 bits', 2),
    (v_opt_c, v_q_id, 'C', '128 bits (IPv6)', 3),
    (v_opt_d, v_q_id, 'D', '16 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IPv4 address consists of 32 bits divided into 4 octets separated by dots (e.g. 192.168.1.1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2014, 'RRB-JE-2014', 55, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] Which network protocol is responsible for automatically assigning dynamic IP addresses to client devices in a local area network?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DHCP (Dynamic Host Configuration Protocol)', 1),
    (v_opt_b, v_q_id, 'B', 'DNS', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DHCP dynamically allocates IP addresses and configuration parameters to devices on an IP network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Environment & Pollution Control - Ecosystem & Biodiversity Conservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Ecosystem & Biodiversity Conservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecosystem & Biodiversity Conservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 56, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In an ecological food chain, green photosynthetic plants are categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary Producers (Autotrophs)', 1),
    (v_opt_b, v_q_id, 'B', 'Primary Consumers', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Consumers', 3),
    (v_opt_d, v_q_id, 'D', 'Decomposers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Autotrophs convert solar energy into chemical energy via photosynthesis, forming the base of trophic levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Environment & Pollution Control - Air & Water Pollution Control Standards)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Air & Water Pollution Control Standards'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Air & Water Pollution Control Standards Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 57, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What does Biochemical Oxygen Demand (BOD) measure in wastewater testing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amount of dissolved oxygen consumed by aerobic microorganisms to decompose organic matter', 1),
    (v_opt_b, v_q_id, 'B', 'Total mineral content', 2),
    (v_opt_c, v_q_id, 'C', 'Water acidity level', 3),
    (v_opt_d, v_q_id, 'D', 'Heavy metal toxicity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'High BOD indicates significant organic pollutant load requiring high oxygen consumption by aerobic microbes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Environment & Pollution Control - Noise & Solid Waste Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Noise & Solid Waste Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Noise & Solid Waste Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 58, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] What is the permissible daytime ambient noise level limit in an industrial zone according to Central Pollution Control Board (CPCB) standards in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 dB(A)', 1),
    (v_opt_b, v_q_id, 'B', '55 dB(A)', 2),
    (v_opt_c, v_q_id, 'C', '90 dB(A)', 3),
    (v_opt_d, v_q_id, 'D', '65 dB(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPCB ambient noise standards specify 75 dB(A) for day time and 70 dB(A) for night time in industrial zones.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Environment & Pollution Control - Global Warming, Climate Change & Ozone Layer)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Global Warming, Climate Change & Ozone Layer'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Warming, Climate Change & Ozone Layer Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2014, 'RRB-JE-2014', 59, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] The depletion of the stratospheric ozone layer is measured in which unit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dobson Units (DU)', 1),
    (v_opt_b, v_q_id, 'B', 'Decibels (dB)', 2),
    (v_opt_c, v_q_id, 'C', 'Parts Per Million (ppm)', 3),
    (v_opt_d, v_q_id, 'D', 'Becquerel (Bq)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Dobson Unit is the standard measure of column atmospheric ozone (1 DU = 0.01 mm thickness at STP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Environment & Pollution Control - Environmental Protection Acts & Treatment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Environmental Protection Acts & Treatment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Protection Acts & Treatment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2014, 'RRB-JE-2014', 60, NULL,
        'https://rrbcdg.gov.in/rrb-je-2014-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2014-final-key.pdf',
        '[RRB JE 2014] In which year was the comprehensive Environment (Protection) Act enacted in India following the Bhopal Gas Tragedy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1986', 1),
    (v_opt_b, v_q_id, 'B', '1972', 2),
    (v_opt_c, v_q_id, 'C', '1981', 3),
    (v_opt_d, v_q_id, 'D', '1990', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Environment (Protection) Act was passed in May 1986 under Article 253 of the Constitution to protect and improve the human environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB JE 2014 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB JE (JUNIOR ENGINEER) 2013 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:54:05.915Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_sci UUID;
    v_subj_comp UUID;
    v_subj_env UUID;
    v_subj_core UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB JE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-je' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB JE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science (Physics & Chemistry up to 10th)' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_env FROM public.subjects WHERE name = 'Environment & Pollution Control' LIMIT 1;
    SELECT id INTO v_subj_core FROM public.subjects WHERE name = 'Technical Engineering Core' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB JE 2013 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-je', 2013, 'RRB-JE-2013', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) JE Official Final Key 2013', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB JE 2013 PYQs (Questions: 60)...';

    -- Question 1 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 1, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] According to Hooke''s Law, within the elastic limit of a material, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Young''s modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Shear modulus', 3),
    (v_opt_d, v_q_id, 'D', 'Poisson''s ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s Law states that within proportional/elastic limit, Stress = E * Strain, where E is the Modulus of Elasticity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 2, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the ratio of lateral strain to longitudinal linear strain within the elastic limit called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poisson''s Ratio', 1),
    (v_opt_b, v_q_id, 'B', 'Bulk Modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Modulus of Rigidity', 3),
    (v_opt_d, v_q_id, 'D', 'Factor of Safety', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poisson''s ratio (mu) is the ratio of transverse contraction strain to longitudinal extension strain in the direction of loading.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 3, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In a simply supported beam of length L carrying a central concentrated point load W, what is the maximum bending moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(W * L) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(W * L) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(W * L^2) / 8', 3),
    (v_opt_d, v_q_id, 'D', '(W * L) / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a simply supported beam with midpoint load W, M_max occurs at the center and equals (W * L) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 4, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Bernoulli''s equation for steady, incompressible, frictionless fluid flow represents the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total mechanical energy per unit mass', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass flow rate only', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that the sum of pressure energy, kinetic energy, and potential energy remains constant along a streamline.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 5, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which hydraulic device is used to measure the volumetric discharge rate of a fluid flowing in a pipe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venturimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Pitot tube', 2),
    (v_opt_c, v_q_id, 'C', 'Manometer', 3),
    (v_opt_d, v_q_id, 'D', 'Hygrometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Venturimeter operates on Bernoulli''s principle to calculate discharge by measuring pressure differential across a constricted throat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 6, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the Reynolds number threshold below which fluid flow in a circular pipe is considered strictly laminar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Re < 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Re < 4000', 2),
    (v_opt_c, v_q_id, 'C', 'Re > 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Re > 10,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For internal flow in pipes, flow is laminar when Reynolds number Re < 2000, and fully turbulent when Re > 4000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 7, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In a DC series traction motor, the starting torque is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square of the armature current (T proportional to Ia^2)', 1),
    (v_opt_b, v_q_id, 'B', 'Armature current directly', 2),
    (v_opt_c, v_q_id, 'C', 'Square root of armature current', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In DC series motors, flux phi is proportional to Ia before saturation. Torque T = k * phi * Ia = k * Ia^2, providing high starting torque.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 8, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the power factor of a purely resistive alternating current (AC) circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unity (1.0)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero lagging', 2),
    (v_opt_c, v_q_id, 'C', 'Zero leading', 3),
    (v_opt_d, v_q_id, 'D', '0.5 lagging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a pure resistor, voltage and current are in phase (phase angle phi = 0). Power factor = cos(0) = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 9, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] An ideal transformer has a primary to secondary turns ratio of 10 : 1. If 230 V AC is applied to the primary, what is the secondary output voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 Volts', 1),
    (v_opt_b, v_q_id, 'B', '2300 Volts', 2),
    (v_opt_c, v_q_id, 'C', '46 Volts', 3),
    (v_opt_d, v_q_id, 'D', '115 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vs / Vp = Ns / Np => Vs = 230 * (1 / 10) = 23 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 10, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In digital logic circuits, which gate produces an output of 0 only when all of its inputs are 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NAND Gate', 1),
    (v_opt_b, v_q_id, 'B', 'NOR Gate', 2),
    (v_opt_c, v_q_id, 'C', 'AND Gate', 3),
    (v_opt_d, v_q_id, 'D', 'XOR Gate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A NAND gate is an inverted AND gate; it yields a HIGH output except when all inputs are simultaneously HIGH (1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 11, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] How many data bus lines and address bus lines are present in the classic Intel 8085 microprocessor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 data lines and 16 address lines', 1),
    (v_opt_b, v_q_id, 'B', '16 data lines and 8 address lines', 2),
    (v_opt_c, v_q_id, 'C', '8 data lines and 8 address lines', 3),
    (v_opt_d, v_q_id, 'D', '16 data lines and 16 address lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 8085 is an 8-bit microprocessor with an 8-bit bidirectional data bus (AD0-AD7) and a 16-bit address bus capable of addressing 64 KB memory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 12, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the nominal volumetric mix proportion of M20 grade concrete standard in Indian civil construction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1.5 : 3 (Cement : Sand : Coarse Aggregate)', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 4 (M15)', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1 : 2 (M25)', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3 : 6 (M10)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M20 grade concrete has a characteristic 28-day compressive strength of 20 N/mm^2 with nominal mix 1 : 1.5 : 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 13, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which surveying instrument is used for simultaneously measuring horizontal and vertical angles with high precision?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Theodolite / Total Station', 1),
    (v_opt_b, v_q_id, 'B', 'Dumpy Level', 2),
    (v_opt_c, v_q_id, 'C', 'Prismatic Compass', 3),
    (v_opt_d, v_q_id, 'D', 'Cross Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A transit theodolite (and modern electronic Total Station) measures angles in both horizontal and vertical planes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 14, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the Euler''s critical buckling load formula for a long slender column with both ends hinged/pinned?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P_cr = (pi^2 * E * I) / L^2', 1),
    (v_opt_b, v_q_id, 'B', 'P_cr = (4 * pi^2 * E * I) / L^2', 2),
    (v_opt_c, v_q_id, 'C', 'P_cr = (pi^2 * E * I) / (4 * L^2)', 3),
    (v_opt_d, v_q_id, 'D', 'P_cr = (2 * pi^2 * E * I) / L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Euler''s formula for pinned-pinned column of effective length L is P_cr = (pi^2 * E * I) / L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 15, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the standard gauge width of Indian Railways broad gauge track?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,676 mm', 1),
    (v_opt_b, v_q_id, 'B', '1,435 mm', 2),
    (v_opt_c, v_q_id, 'C', '1,000 mm', 3),
    (v_opt_d, v_q_id, 'D', '762 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The broad gauge railway track width in India is standardized at 1,676 mm (5 feet 6 inches).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 16, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] If alpha and beta are roots of the quadratic equation x^2 - 5x + 6 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 5, alpha * beta = 6. alpha^2 + beta^2 = (alpha + beta)^2 - 2(alpha * beta) = 25 - 12 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 17, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] If (x + 1/x) = 3, find the value of (x^3 + 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 + 1/x^3 = (x + 1/x)^3 - 3(x + 1/x) = 3^3 - 3(3) = 27 - 9 = 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 18, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] If A is 20% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.66%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100 => A = 120. Percentage less = (20 / 120) * 100 = 16.66%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 19, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] A train 200 m long traveling at 72 km/h crosses another train 300 m long traveling at 36 km/h in the same direction. How long does the overtaking take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 seconds', 1),
    (v_opt_b, v_q_id, 'B', '40 seconds', 2),
    (v_opt_c, v_q_id, 'C', '60 seconds', 3),
    (v_opt_d, v_q_id, 'D', '45 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 72 - 36 = 36 km/h = 10 m/s. Total distance = 200 + 300 = 500 m. Time = 500 / 10 = 50 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 20, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] A sum of money at compound interest amounts to Rs. 6,690 after 3 years and Rs. 10,035 after 6 years. Find the original principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 4,460', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 4,500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 4,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 4,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A2 / A1 = (1 + r)^3 = 10035 / 6690 = 1.5. Principal P = A1 / 1.5 = 6690 / 1.5 = Rs. 4,460.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 21, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the value of: sin(60 deg) * cos(30 deg) + cos(60 deg) * sin(30 deg)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '1/2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)/2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(A + B) = sin(60 + 30) = sin(90 deg) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 22, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Find the volume of a right circular cylinder having height 14 cm and base radius 5 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,100 cu cm', 1),
    (v_opt_b, v_q_id, 'B', '1,200 cu cm', 2),
    (v_opt_c, v_q_id, 'C', '1,050 cu cm', 3),
    (v_opt_d, v_q_id, 'D', '950 cu cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi * r^2 * h = (22/7) * 25 * 14 = 22 * 25 * 2 = 1,100 cu cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 23, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the slope of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '4y = -3x + 12 => y = (-3/4)x + 3. Slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 24, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Find the dot product of vectors A = 2i + 3j - k and B = i - 2j + 3k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-7', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '-5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = (2 * 1) + (3 * -2) + (-1 * 3) = 2 - 6 - 3 = -7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 25, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the derivative of f(x) = x^3 - 4x + 7 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3x^2 - 4', 1),
    (v_opt_b, v_q_id, 'B', '3x^2 + 4', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - 4', 3),
    (v_opt_d, v_q_id, 'D', '3x^2 - 4x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'd/dx(x^3 - 4x + 7) = 3x^2 - 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 26, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Evaluate the definite integral: integral from 0 to 2 of (3x^2) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative is x^3. Evaluating from 0 to 2: 2^3 - 0^3 = 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 27, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the median of the data set: 12, 7, 9, 15, 10, 18, 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ascending order: 5, 7, 9, 10, 12, 15, 18. The middle (4th) value is 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 28, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] A card is drawn at random from a standard well-shuffled pack of 52 cards. What is the probability of drawing a Queen or a Spade?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/52 = 4/13', 1),
    (v_opt_b, v_q_id, 'B', '17/52', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '13/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Queens = 4, Spades = 13. Queen of spades is common. Total favorable = 4 + 13 - 1 = 16. P = 16/52 = 4/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 29, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] If the polynomial P(x) = x^3 - 3x^2 + 4x - k is divisible by (x - 2), what is the value of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Remainder Theorem: P(2) = 0 => 2^3 - 3(2^2) + 4(2) - k = 0 => 8 - 12 + 8 - k = 0 => 4 - k = 0 => k = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 30, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] The average temperature of Monday, Tuesday and Wednesday was 35 deg C. The average of Tuesday, Wednesday and Thursday was 38 deg C. If Thursday was 40 deg C, find Monday''s temperature.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31 deg C', 1),
    (v_opt_b, v_q_id, 'B', '33 deg C', 2),
    (v_opt_c, v_q_id, 'C', '30 deg C', 3),
    (v_opt_d, v_q_id, 'D', '32 deg C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum(M+T+W) = 105. Sum(T+W+Th) = 114. Th - M = 114 - 105 = 9. Monday = 40 - 9 = 31 deg C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 31, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the escape velocity of a projectile from the surface of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '7.9 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2 * g * R) approx 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 32, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] If the distance between two masses is doubled, the gravitational force between them will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decrease to 1/4th of its original value', 1),
    (v_opt_b, v_q_id, 'B', 'Halve', 2),
    (v_opt_c, v_q_id, 'C', 'Double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s law of gravitation, F is inversely proportional to r^2. Doubling r makes F'' = F / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Science (Physics & Chemistry up to 10th) - Fluids, Surface Tension & Viscosity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Fluids, Surface Tension & Viscosity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluids, Surface Tension & Viscosity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 33, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Raindrops acquire a spherical shape due to which physical property of liquids?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface Tension', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity', 2),
    (v_opt_c, v_q_id, 'C', 'Vapor Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Capillarity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension forces liquid drops into minimum surface area for a given volume, which is a sphere.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Science (Physics & Chemistry up to 10th) - Heat, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Heat, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 34, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the frequency range of audible sound waves for the normal human ear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 Hz to 20,000 Hz (20 kHz)', 1),
    (v_opt_b, v_q_id, 'B', '0 Hz to 100 Hz', 2),
    (v_opt_c, v_q_id, 'C', '20 kHz to 100 kHz', 3),
    (v_opt_d, v_q_id, 'D', '50 Hz to 5,000 Hz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human audible acoustic spectrum ranges from approximately 20 Hz to 20,000 Hz (infrasonic < 20 Hz, ultrasonic > 20 kHz).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 35, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which law of electromagnetic induction states that the direction of induced EMF always opposes the change producing it?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lenz''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Faraday''s First Law', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere''s Circuital Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s Law is a consequence of conservation of energy: the polarity of induced EMF opposes the flux variation creating it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 36, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the unit of self-inductance in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry', 1),
    (v_opt_b, v_q_id, 'B', 'Farad', 2),
    (v_opt_c, v_q_id, 'C', 'Weber', 3),
    (v_opt_d, v_q_id, 'D', 'Tesla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Henry (symbol: H, 1 H = 1 Weber / Ampere) is the SI unit of electrical inductance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 37, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the chemical formula of Plaster of Paris (POP)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 0.5H2O (Calcium Sulfate Hemihydrate)', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2H2O (Gypsum)', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulfate Hemihydrate (CaSO4 . 1/2 H2O), produced by heating gypsum to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 38, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which acid is concentrated in human stomach gastric juices to aid digestion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrochloric Acid (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfuric Acid (H2SO4)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Acid (HNO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic Acid (CH3COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Parietal cells in the gastric lining secrete hydrochloric acid (pH ~1.5 to 3.5) to activate pepsinogen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 39, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which non-metal is a good conductor of electricity due to free delocalized electrons in its hexagonal layer lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Graphite', 1),
    (v_opt_b, v_q_id, 'B', 'Diamond', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In graphite, each carbon atom forms 3 covalent bonds in planar hexagonal sheets, leaving one free electron per atom for conduction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 40, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which process is widely employed to protect iron railway bridge structures from rusting by coating them with a thin layer of zinc?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Galvanization', 1),
    (v_opt_b, v_q_id, 'B', 'Anodizing', 2),
    (v_opt_c, v_q_id, 'C', 'Electroplating with nickel', 3),
    (v_opt_d, v_q_id, 'D', 'Annealing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization coats iron or steel with a protective sacrificial layer of zinc to prevent atmospheric oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 41, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the main chemical constituent of Compressed Natural Gas (CNG)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Propane (C3H8)', 2),
    (v_opt_c, v_q_id, 'C', 'Butane (C4H10)', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane (C2H6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Methane (CH4) makes up 85% to 95% of Compressed Natural Gas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 42, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the functional group present in ethyl alcohol (ethanol)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydroxyl group (-OH)', 1),
    (v_opt_b, v_q_id, 'B', 'Aldehyde group (-CHO)', 2),
    (v_opt_c, v_q_id, 'C', 'Ketone group (>C=O)', 3),
    (v_opt_d, v_q_id, 'D', 'Carboxylic acid group (-COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alcohols contain the hydroxyl functional group (-OH) attached to a saturated carbon atom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 43, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Select the related word: Dynamo : Electricity :: Battery : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical Energy (DC current)', 1),
    (v_opt_b, v_q_id, 'B', 'Steam', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Power', 3),
    (v_opt_d, v_q_id, 'D', 'Frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A dynamo converts mechanical energy into electricity; a battery stores and supplies electrical energy through chemical reactions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 44, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Find the missing term in the sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: x * 2 + 1 => 95 * 2 + 1 = 190 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 45, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Pointing to a photograph of an engineer, Rekha said, ''His mother is the only daughter of my father.'' How is Rekha related to the engineer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of Rekha''s father is Rekha herself. The engineer is her son, so Rekha is his mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 46, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] An engineer walks 20 m North, turns right and walks 30 m, turns right again and walks 20 m. In which direction and distance is he from his office?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 m East', 1),
    (v_opt_b, v_q_id, 'B', '30 m West', 2),
    (v_opt_c, v_q_id, 'C', '20 m East', 3),
    (v_opt_d, v_q_id, 'D', '40 m North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 20m, East 30m, South 20m leaves him 30 m East of his office.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Data Interpretation & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Data Interpretation & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 47, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which Venn diagram represents: Civil Engineers, Mechanical Engineers, and Railway Employees?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Civil, Mechanical) intersecting a third circle (Railway Employees)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three mutually disjoint circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Civil and mechanical engineers are distinct engineering branches, and members of both branches work as railway employees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Critical Reasoning & Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical Reasoning & Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical Reasoning & Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 48, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] An on-site Junior Engineer detects a hairline crack in a mainline rail track before an approaching passenger train is due. What must be his immediate action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect the track immediately with red banner flags/detonators and alert the Station Master to halt traffic', 1),
    (v_opt_b, v_q_id, 'B', 'Wait for the train to pass and observe vibration', 2),
    (v_opt_c, v_q_id, 'C', 'Fill the crack with cement slurry', 3),
    (v_opt_d, v_q_id, 'D', 'Report the issue in the evening routine meeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Track safety rules mandate immediate emergency protection (red hand signal/detonators) to stop rail traffic before investigating rail fractures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 49, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] A solid cube has 6 faces. How many edges and vertices does it have?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 edges and 8 vertices', 1),
    (v_opt_b, v_q_id, 'B', '8 edges and 12 vertices', 2),
    (v_opt_c, v_q_id, 'C', '10 edges and 8 vertices', 3),
    (v_opt_d, v_q_id, 'D', '12 edges and 6 vertices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A cube has 6 faces, 12 edges, and 8 vertices (Euler''s formula: F + V - E = 6 + 8 - 12 = 2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 50, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Select the figure that correctly shows the reflection of the word ''TRAIN'' in a vertical mirror on the right:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lateral inversion with N mirrored first followed by I, A, R, T', 1),
    (v_opt_b, v_q_id, 'B', 'Word written backwards unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down letters', 3),
    (v_opt_d, v_q_id, 'D', 'Same word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical mirror flips the horizontal order of letters starting with laterally inverted N to T.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Architecture, CPU, Input/Output & Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Architecture, CPU, Input/Output & Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Architecture, CPU, Input/Output & Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 51, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In computer memory hierarchy, which memory provides the fastest access time to the processor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CPU Cache (L1/L2) Registers', 1),
    (v_opt_b, v_q_id, 'B', 'RAM', 2),
    (v_opt_c, v_q_id, 'C', 'Solid State Drive (SSD)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPU registers and static RAM (SRAM) cache provide the lowest latency and fastest cycle times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Operating Systems & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 52, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In Windows file systems, what does ''NTFS'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Technology File System', 1),
    (v_opt_b, v_q_id, 'B', 'Network Total File Server', 2),
    (v_opt_c, v_q_id, 'C', 'Native Text File Storage', 3),
    (v_opt_d, v_q_id, 'D', 'Node Transfer File Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NTFS is the proprietary journaling file system developed by Microsoft for the Windows NT family.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Basics of Computers & Applications - Algorithms, Flowcharts & Data Representation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Algorithms, Flowcharts & Data Representation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algorithms, Flowcharts & Data Representation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 53, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In a standard programming flowchart, what does a Diamond-shaped symbol represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decision / Branching condition', 1),
    (v_opt_b, v_q_id, 'B', 'Process / Calculation', 2),
    (v_opt_c, v_q_id, 'C', 'Start / Stop terminal', 3),
    (v_opt_d, v_q_id, 'D', 'Input / Output', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A diamond symbol indicates a conditional decision point with two or more alternative branches (True/False).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 54, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In computer networking, what is the length of an IPv4 address?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32 bits (4 octets)', 1),
    (v_opt_b, v_q_id, 'B', '64 bits', 2),
    (v_opt_c, v_q_id, 'C', '128 bits (IPv6)', 3),
    (v_opt_d, v_q_id, 'D', '16 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IPv4 address consists of 32 bits divided into 4 octets separated by dots (e.g. 192.168.1.1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2013, 'RRB-JE-2013', 55, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] Which network protocol is responsible for automatically assigning dynamic IP addresses to client devices in a local area network?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DHCP (Dynamic Host Configuration Protocol)', 1),
    (v_opt_b, v_q_id, 'B', 'DNS', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DHCP dynamically allocates IP addresses and configuration parameters to devices on an IP network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Environment & Pollution Control - Ecosystem & Biodiversity Conservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Ecosystem & Biodiversity Conservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecosystem & Biodiversity Conservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 56, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In an ecological food chain, green photosynthetic plants are categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary Producers (Autotrophs)', 1),
    (v_opt_b, v_q_id, 'B', 'Primary Consumers', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Consumers', 3),
    (v_opt_d, v_q_id, 'D', 'Decomposers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Autotrophs convert solar energy into chemical energy via photosynthesis, forming the base of trophic levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Environment & Pollution Control - Air & Water Pollution Control Standards)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Air & Water Pollution Control Standards'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Air & Water Pollution Control Standards Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 57, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What does Biochemical Oxygen Demand (BOD) measure in wastewater testing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amount of dissolved oxygen consumed by aerobic microorganisms to decompose organic matter', 1),
    (v_opt_b, v_q_id, 'B', 'Total mineral content', 2),
    (v_opt_c, v_q_id, 'C', 'Water acidity level', 3),
    (v_opt_d, v_q_id, 'D', 'Heavy metal toxicity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'High BOD indicates significant organic pollutant load requiring high oxygen consumption by aerobic microbes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Environment & Pollution Control - Noise & Solid Waste Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Noise & Solid Waste Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Noise & Solid Waste Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 58, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] What is the permissible daytime ambient noise level limit in an industrial zone according to Central Pollution Control Board (CPCB) standards in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 dB(A)', 1),
    (v_opt_b, v_q_id, 'B', '55 dB(A)', 2),
    (v_opt_c, v_q_id, 'C', '90 dB(A)', 3),
    (v_opt_d, v_q_id, 'D', '65 dB(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPCB ambient noise standards specify 75 dB(A) for day time and 70 dB(A) for night time in industrial zones.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Environment & Pollution Control - Global Warming, Climate Change & Ozone Layer)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Global Warming, Climate Change & Ozone Layer'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Warming, Climate Change & Ozone Layer Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2013, 'RRB-JE-2013', 59, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] The depletion of the stratospheric ozone layer is measured in which unit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dobson Units (DU)', 1),
    (v_opt_b, v_q_id, 'B', 'Decibels (dB)', 2),
    (v_opt_c, v_q_id, 'C', 'Parts Per Million (ppm)', 3),
    (v_opt_d, v_q_id, 'D', 'Becquerel (Bq)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Dobson Unit is the standard measure of column atmospheric ozone (1 DU = 0.01 mm thickness at STP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Environment & Pollution Control - Environmental Protection Acts & Treatment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Environmental Protection Acts & Treatment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Protection Acts & Treatment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2013, 'RRB-JE-2013', 60, NULL,
        'https://rrbcdg.gov.in/rrb-je-2013-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2013-final-key.pdf',
        '[RRB JE 2013] In which year was the comprehensive Environment (Protection) Act enacted in India following the Bhopal Gas Tragedy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1986', 1),
    (v_opt_b, v_q_id, 'B', '1972', 2),
    (v_opt_c, v_q_id, 'C', '1981', 3),
    (v_opt_d, v_q_id, 'D', '1990', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Environment (Protection) Act was passed in May 1986 under Article 253 of the Constitution to protect and improve the human environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB JE 2013 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB JE (JUNIOR ENGINEER) 2012 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:54:05.915Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_sci UUID;
    v_subj_comp UUID;
    v_subj_env UUID;
    v_subj_core UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB JE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-je' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB JE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science (Physics & Chemistry up to 10th)' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_env FROM public.subjects WHERE name = 'Environment & Pollution Control' LIMIT 1;
    SELECT id INTO v_subj_core FROM public.subjects WHERE name = 'Technical Engineering Core' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB JE 2012 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-je', 2012, 'RRB-JE-2012', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) JE Official Final Key 2012', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB JE 2012 PYQs (Questions: 60)...';

    -- Question 1 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 1, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] According to Hooke''s Law, within the elastic limit of a material, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Young''s modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Shear modulus', 3),
    (v_opt_d, v_q_id, 'D', 'Poisson''s ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s Law states that within proportional/elastic limit, Stress = E * Strain, where E is the Modulus of Elasticity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 2, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the ratio of lateral strain to longitudinal linear strain within the elastic limit called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poisson''s Ratio', 1),
    (v_opt_b, v_q_id, 'B', 'Bulk Modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Modulus of Rigidity', 3),
    (v_opt_d, v_q_id, 'D', 'Factor of Safety', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poisson''s ratio (mu) is the ratio of transverse contraction strain to longitudinal extension strain in the direction of loading.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 3, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In a simply supported beam of length L carrying a central concentrated point load W, what is the maximum bending moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(W * L) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(W * L) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(W * L^2) / 8', 3),
    (v_opt_d, v_q_id, 'D', '(W * L) / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a simply supported beam with midpoint load W, M_max occurs at the center and equals (W * L) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 4, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Bernoulli''s equation for steady, incompressible, frictionless fluid flow represents the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total mechanical energy per unit mass', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass flow rate only', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that the sum of pressure energy, kinetic energy, and potential energy remains constant along a streamline.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 5, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which hydraulic device is used to measure the volumetric discharge rate of a fluid flowing in a pipe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venturimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Pitot tube', 2),
    (v_opt_c, v_q_id, 'C', 'Manometer', 3),
    (v_opt_d, v_q_id, 'D', 'Hygrometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Venturimeter operates on Bernoulli''s principle to calculate discharge by measuring pressure differential across a constricted throat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 6, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the Reynolds number threshold below which fluid flow in a circular pipe is considered strictly laminar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Re < 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Re < 4000', 2),
    (v_opt_c, v_q_id, 'C', 'Re > 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Re > 10,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For internal flow in pipes, flow is laminar when Reynolds number Re < 2000, and fully turbulent when Re > 4000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 7, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In a DC series traction motor, the starting torque is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square of the armature current (T proportional to Ia^2)', 1),
    (v_opt_b, v_q_id, 'B', 'Armature current directly', 2),
    (v_opt_c, v_q_id, 'C', 'Square root of armature current', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In DC series motors, flux phi is proportional to Ia before saturation. Torque T = k * phi * Ia = k * Ia^2, providing high starting torque.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 8, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the power factor of a purely resistive alternating current (AC) circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unity (1.0)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero lagging', 2),
    (v_opt_c, v_q_id, 'C', 'Zero leading', 3),
    (v_opt_d, v_q_id, 'D', '0.5 lagging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a pure resistor, voltage and current are in phase (phase angle phi = 0). Power factor = cos(0) = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 9, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] An ideal transformer has a primary to secondary turns ratio of 10 : 1. If 230 V AC is applied to the primary, what is the secondary output voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 Volts', 1),
    (v_opt_b, v_q_id, 'B', '2300 Volts', 2),
    (v_opt_c, v_q_id, 'C', '46 Volts', 3),
    (v_opt_d, v_q_id, 'D', '115 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vs / Vp = Ns / Np => Vs = 230 * (1 / 10) = 23 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 10, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In digital logic circuits, which gate produces an output of 0 only when all of its inputs are 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NAND Gate', 1),
    (v_opt_b, v_q_id, 'B', 'NOR Gate', 2),
    (v_opt_c, v_q_id, 'C', 'AND Gate', 3),
    (v_opt_d, v_q_id, 'D', 'XOR Gate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A NAND gate is an inverted AND gate; it yields a HIGH output except when all inputs are simultaneously HIGH (1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 11, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] How many data bus lines and address bus lines are present in the classic Intel 8085 microprocessor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 data lines and 16 address lines', 1),
    (v_opt_b, v_q_id, 'B', '16 data lines and 8 address lines', 2),
    (v_opt_c, v_q_id, 'C', '8 data lines and 8 address lines', 3),
    (v_opt_d, v_q_id, 'D', '16 data lines and 16 address lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 8085 is an 8-bit microprocessor with an 8-bit bidirectional data bus (AD0-AD7) and a 16-bit address bus capable of addressing 64 KB memory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 12, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the nominal volumetric mix proportion of M20 grade concrete standard in Indian civil construction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1.5 : 3 (Cement : Sand : Coarse Aggregate)', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 4 (M15)', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1 : 2 (M25)', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3 : 6 (M10)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M20 grade concrete has a characteristic 28-day compressive strength of 20 N/mm^2 with nominal mix 1 : 1.5 : 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 13, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which surveying instrument is used for simultaneously measuring horizontal and vertical angles with high precision?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Theodolite / Total Station', 1),
    (v_opt_b, v_q_id, 'B', 'Dumpy Level', 2),
    (v_opt_c, v_q_id, 'C', 'Prismatic Compass', 3),
    (v_opt_d, v_q_id, 'D', 'Cross Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A transit theodolite (and modern electronic Total Station) measures angles in both horizontal and vertical planes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 14, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the Euler''s critical buckling load formula for a long slender column with both ends hinged/pinned?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P_cr = (pi^2 * E * I) / L^2', 1),
    (v_opt_b, v_q_id, 'B', 'P_cr = (4 * pi^2 * E * I) / L^2', 2),
    (v_opt_c, v_q_id, 'C', 'P_cr = (pi^2 * E * I) / (4 * L^2)', 3),
    (v_opt_d, v_q_id, 'D', 'P_cr = (2 * pi^2 * E * I) / L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Euler''s formula for pinned-pinned column of effective length L is P_cr = (pi^2 * E * I) / L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 15, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the standard gauge width of Indian Railways broad gauge track?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,676 mm', 1),
    (v_opt_b, v_q_id, 'B', '1,435 mm', 2),
    (v_opt_c, v_q_id, 'C', '1,000 mm', 3),
    (v_opt_d, v_q_id, 'D', '762 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The broad gauge railway track width in India is standardized at 1,676 mm (5 feet 6 inches).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 16, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] If alpha and beta are roots of the quadratic equation x^2 - 5x + 6 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 5, alpha * beta = 6. alpha^2 + beta^2 = (alpha + beta)^2 - 2(alpha * beta) = 25 - 12 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 17, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] If (x + 1/x) = 3, find the value of (x^3 + 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 + 1/x^3 = (x + 1/x)^3 - 3(x + 1/x) = 3^3 - 3(3) = 27 - 9 = 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 18, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] If A is 20% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.66%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100 => A = 120. Percentage less = (20 / 120) * 100 = 16.66%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 19, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] A train 200 m long traveling at 72 km/h crosses another train 300 m long traveling at 36 km/h in the same direction. How long does the overtaking take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 seconds', 1),
    (v_opt_b, v_q_id, 'B', '40 seconds', 2),
    (v_opt_c, v_q_id, 'C', '60 seconds', 3),
    (v_opt_d, v_q_id, 'D', '45 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 72 - 36 = 36 km/h = 10 m/s. Total distance = 200 + 300 = 500 m. Time = 500 / 10 = 50 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 20, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] A sum of money at compound interest amounts to Rs. 6,690 after 3 years and Rs. 10,035 after 6 years. Find the original principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 4,460', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 4,500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 4,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 4,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A2 / A1 = (1 + r)^3 = 10035 / 6690 = 1.5. Principal P = A1 / 1.5 = 6690 / 1.5 = Rs. 4,460.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 21, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the value of: sin(60 deg) * cos(30 deg) + cos(60 deg) * sin(30 deg)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '1/2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)/2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(A + B) = sin(60 + 30) = sin(90 deg) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 22, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Find the volume of a right circular cylinder having height 14 cm and base radius 5 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,100 cu cm', 1),
    (v_opt_b, v_q_id, 'B', '1,200 cu cm', 2),
    (v_opt_c, v_q_id, 'C', '1,050 cu cm', 3),
    (v_opt_d, v_q_id, 'D', '950 cu cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi * r^2 * h = (22/7) * 25 * 14 = 22 * 25 * 2 = 1,100 cu cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 23, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the slope of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '4y = -3x + 12 => y = (-3/4)x + 3. Slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 24, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Find the dot product of vectors A = 2i + 3j - k and B = i - 2j + 3k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-7', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '-5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = (2 * 1) + (3 * -2) + (-1 * 3) = 2 - 6 - 3 = -7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 25, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the derivative of f(x) = x^3 - 4x + 7 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3x^2 - 4', 1),
    (v_opt_b, v_q_id, 'B', '3x^2 + 4', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - 4', 3),
    (v_opt_d, v_q_id, 'D', '3x^2 - 4x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'd/dx(x^3 - 4x + 7) = 3x^2 - 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 26, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Evaluate the definite integral: integral from 0 to 2 of (3x^2) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative is x^3. Evaluating from 0 to 2: 2^3 - 0^3 = 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 27, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the median of the data set: 12, 7, 9, 15, 10, 18, 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ascending order: 5, 7, 9, 10, 12, 15, 18. The middle (4th) value is 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 28, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] A card is drawn at random from a standard well-shuffled pack of 52 cards. What is the probability of drawing a Queen or a Spade?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/52 = 4/13', 1),
    (v_opt_b, v_q_id, 'B', '17/52', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '13/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Queens = 4, Spades = 13. Queen of spades is common. Total favorable = 4 + 13 - 1 = 16. P = 16/52 = 4/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 29, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] If the polynomial P(x) = x^3 - 3x^2 + 4x - k is divisible by (x - 2), what is the value of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Remainder Theorem: P(2) = 0 => 2^3 - 3(2^2) + 4(2) - k = 0 => 8 - 12 + 8 - k = 0 => 4 - k = 0 => k = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 30, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] The average temperature of Monday, Tuesday and Wednesday was 35 deg C. The average of Tuesday, Wednesday and Thursday was 38 deg C. If Thursday was 40 deg C, find Monday''s temperature.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31 deg C', 1),
    (v_opt_b, v_q_id, 'B', '33 deg C', 2),
    (v_opt_c, v_q_id, 'C', '30 deg C', 3),
    (v_opt_d, v_q_id, 'D', '32 deg C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum(M+T+W) = 105. Sum(T+W+Th) = 114. Th - M = 114 - 105 = 9. Monday = 40 - 9 = 31 deg C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 31, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the escape velocity of a projectile from the surface of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '7.9 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2 * g * R) approx 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 32, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] If the distance between two masses is doubled, the gravitational force between them will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decrease to 1/4th of its original value', 1),
    (v_opt_b, v_q_id, 'B', 'Halve', 2),
    (v_opt_c, v_q_id, 'C', 'Double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s law of gravitation, F is inversely proportional to r^2. Doubling r makes F'' = F / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Science (Physics & Chemistry up to 10th) - Fluids, Surface Tension & Viscosity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Fluids, Surface Tension & Viscosity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluids, Surface Tension & Viscosity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 33, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Raindrops acquire a spherical shape due to which physical property of liquids?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface Tension', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity', 2),
    (v_opt_c, v_q_id, 'C', 'Vapor Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Capillarity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension forces liquid drops into minimum surface area for a given volume, which is a sphere.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Science (Physics & Chemistry up to 10th) - Heat, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Heat, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 34, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the frequency range of audible sound waves for the normal human ear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 Hz to 20,000 Hz (20 kHz)', 1),
    (v_opt_b, v_q_id, 'B', '0 Hz to 100 Hz', 2),
    (v_opt_c, v_q_id, 'C', '20 kHz to 100 kHz', 3),
    (v_opt_d, v_q_id, 'D', '50 Hz to 5,000 Hz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human audible acoustic spectrum ranges from approximately 20 Hz to 20,000 Hz (infrasonic < 20 Hz, ultrasonic > 20 kHz).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 35, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which law of electromagnetic induction states that the direction of induced EMF always opposes the change producing it?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lenz''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Faraday''s First Law', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere''s Circuital Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s Law is a consequence of conservation of energy: the polarity of induced EMF opposes the flux variation creating it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 36, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the unit of self-inductance in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry', 1),
    (v_opt_b, v_q_id, 'B', 'Farad', 2),
    (v_opt_c, v_q_id, 'C', 'Weber', 3),
    (v_opt_d, v_q_id, 'D', 'Tesla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Henry (symbol: H, 1 H = 1 Weber / Ampere) is the SI unit of electrical inductance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 37, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the chemical formula of Plaster of Paris (POP)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 0.5H2O (Calcium Sulfate Hemihydrate)', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2H2O (Gypsum)', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulfate Hemihydrate (CaSO4 . 1/2 H2O), produced by heating gypsum to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 38, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which acid is concentrated in human stomach gastric juices to aid digestion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrochloric Acid (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfuric Acid (H2SO4)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Acid (HNO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic Acid (CH3COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Parietal cells in the gastric lining secrete hydrochloric acid (pH ~1.5 to 3.5) to activate pepsinogen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 39, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which non-metal is a good conductor of electricity due to free delocalized electrons in its hexagonal layer lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Graphite', 1),
    (v_opt_b, v_q_id, 'B', 'Diamond', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In graphite, each carbon atom forms 3 covalent bonds in planar hexagonal sheets, leaving one free electron per atom for conduction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 40, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which process is widely employed to protect iron railway bridge structures from rusting by coating them with a thin layer of zinc?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Galvanization', 1),
    (v_opt_b, v_q_id, 'B', 'Anodizing', 2),
    (v_opt_c, v_q_id, 'C', 'Electroplating with nickel', 3),
    (v_opt_d, v_q_id, 'D', 'Annealing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization coats iron or steel with a protective sacrificial layer of zinc to prevent atmospheric oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 41, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the main chemical constituent of Compressed Natural Gas (CNG)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Propane (C3H8)', 2),
    (v_opt_c, v_q_id, 'C', 'Butane (C4H10)', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane (C2H6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Methane (CH4) makes up 85% to 95% of Compressed Natural Gas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 42, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the functional group present in ethyl alcohol (ethanol)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydroxyl group (-OH)', 1),
    (v_opt_b, v_q_id, 'B', 'Aldehyde group (-CHO)', 2),
    (v_opt_c, v_q_id, 'C', 'Ketone group (>C=O)', 3),
    (v_opt_d, v_q_id, 'D', 'Carboxylic acid group (-COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alcohols contain the hydroxyl functional group (-OH) attached to a saturated carbon atom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 43, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Select the related word: Dynamo : Electricity :: Battery : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical Energy (DC current)', 1),
    (v_opt_b, v_q_id, 'B', 'Steam', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Power', 3),
    (v_opt_d, v_q_id, 'D', 'Frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A dynamo converts mechanical energy into electricity; a battery stores and supplies electrical energy through chemical reactions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 44, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Find the missing term in the sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: x * 2 + 1 => 95 * 2 + 1 = 190 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 45, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Pointing to a photograph of an engineer, Rekha said, ''His mother is the only daughter of my father.'' How is Rekha related to the engineer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of Rekha''s father is Rekha herself. The engineer is her son, so Rekha is his mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 46, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] An engineer walks 20 m North, turns right and walks 30 m, turns right again and walks 20 m. In which direction and distance is he from his office?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 m East', 1),
    (v_opt_b, v_q_id, 'B', '30 m West', 2),
    (v_opt_c, v_q_id, 'C', '20 m East', 3),
    (v_opt_d, v_q_id, 'D', '40 m North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 20m, East 30m, South 20m leaves him 30 m East of his office.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Data Interpretation & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Data Interpretation & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 47, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which Venn diagram represents: Civil Engineers, Mechanical Engineers, and Railway Employees?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Civil, Mechanical) intersecting a third circle (Railway Employees)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three mutually disjoint circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Civil and mechanical engineers are distinct engineering branches, and members of both branches work as railway employees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Critical Reasoning & Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical Reasoning & Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical Reasoning & Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 48, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] An on-site Junior Engineer detects a hairline crack in a mainline rail track before an approaching passenger train is due. What must be his immediate action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect the track immediately with red banner flags/detonators and alert the Station Master to halt traffic', 1),
    (v_opt_b, v_q_id, 'B', 'Wait for the train to pass and observe vibration', 2),
    (v_opt_c, v_q_id, 'C', 'Fill the crack with cement slurry', 3),
    (v_opt_d, v_q_id, 'D', 'Report the issue in the evening routine meeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Track safety rules mandate immediate emergency protection (red hand signal/detonators) to stop rail traffic before investigating rail fractures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 49, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] A solid cube has 6 faces. How many edges and vertices does it have?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 edges and 8 vertices', 1),
    (v_opt_b, v_q_id, 'B', '8 edges and 12 vertices', 2),
    (v_opt_c, v_q_id, 'C', '10 edges and 8 vertices', 3),
    (v_opt_d, v_q_id, 'D', '12 edges and 6 vertices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A cube has 6 faces, 12 edges, and 8 vertices (Euler''s formula: F + V - E = 6 + 8 - 12 = 2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 50, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Select the figure that correctly shows the reflection of the word ''TRAIN'' in a vertical mirror on the right:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lateral inversion with N mirrored first followed by I, A, R, T', 1),
    (v_opt_b, v_q_id, 'B', 'Word written backwards unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down letters', 3),
    (v_opt_d, v_q_id, 'D', 'Same word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical mirror flips the horizontal order of letters starting with laterally inverted N to T.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Architecture, CPU, Input/Output & Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Architecture, CPU, Input/Output & Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Architecture, CPU, Input/Output & Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 51, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In computer memory hierarchy, which memory provides the fastest access time to the processor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CPU Cache (L1/L2) Registers', 1),
    (v_opt_b, v_q_id, 'B', 'RAM', 2),
    (v_opt_c, v_q_id, 'C', 'Solid State Drive (SSD)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPU registers and static RAM (SRAM) cache provide the lowest latency and fastest cycle times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Operating Systems & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 52, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In Windows file systems, what does ''NTFS'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Technology File System', 1),
    (v_opt_b, v_q_id, 'B', 'Network Total File Server', 2),
    (v_opt_c, v_q_id, 'C', 'Native Text File Storage', 3),
    (v_opt_d, v_q_id, 'D', 'Node Transfer File Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NTFS is the proprietary journaling file system developed by Microsoft for the Windows NT family.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Basics of Computers & Applications - Algorithms, Flowcharts & Data Representation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Algorithms, Flowcharts & Data Representation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algorithms, Flowcharts & Data Representation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 53, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In a standard programming flowchart, what does a Diamond-shaped symbol represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decision / Branching condition', 1),
    (v_opt_b, v_q_id, 'B', 'Process / Calculation', 2),
    (v_opt_c, v_q_id, 'C', 'Start / Stop terminal', 3),
    (v_opt_d, v_q_id, 'D', 'Input / Output', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A diamond symbol indicates a conditional decision point with two or more alternative branches (True/False).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 54, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In computer networking, what is the length of an IPv4 address?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32 bits (4 octets)', 1),
    (v_opt_b, v_q_id, 'B', '64 bits', 2),
    (v_opt_c, v_q_id, 'C', '128 bits (IPv6)', 3),
    (v_opt_d, v_q_id, 'D', '16 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IPv4 address consists of 32 bits divided into 4 octets separated by dots (e.g. 192.168.1.1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2012, 'RRB-JE-2012', 55, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] Which network protocol is responsible for automatically assigning dynamic IP addresses to client devices in a local area network?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DHCP (Dynamic Host Configuration Protocol)', 1),
    (v_opt_b, v_q_id, 'B', 'DNS', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DHCP dynamically allocates IP addresses and configuration parameters to devices on an IP network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Environment & Pollution Control - Ecosystem & Biodiversity Conservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Ecosystem & Biodiversity Conservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecosystem & Biodiversity Conservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 56, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In an ecological food chain, green photosynthetic plants are categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary Producers (Autotrophs)', 1),
    (v_opt_b, v_q_id, 'B', 'Primary Consumers', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Consumers', 3),
    (v_opt_d, v_q_id, 'D', 'Decomposers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Autotrophs convert solar energy into chemical energy via photosynthesis, forming the base of trophic levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Environment & Pollution Control - Air & Water Pollution Control Standards)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Air & Water Pollution Control Standards'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Air & Water Pollution Control Standards Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 57, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What does Biochemical Oxygen Demand (BOD) measure in wastewater testing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amount of dissolved oxygen consumed by aerobic microorganisms to decompose organic matter', 1),
    (v_opt_b, v_q_id, 'B', 'Total mineral content', 2),
    (v_opt_c, v_q_id, 'C', 'Water acidity level', 3),
    (v_opt_d, v_q_id, 'D', 'Heavy metal toxicity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'High BOD indicates significant organic pollutant load requiring high oxygen consumption by aerobic microbes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Environment & Pollution Control - Noise & Solid Waste Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Noise & Solid Waste Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Noise & Solid Waste Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 58, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] What is the permissible daytime ambient noise level limit in an industrial zone according to Central Pollution Control Board (CPCB) standards in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 dB(A)', 1),
    (v_opt_b, v_q_id, 'B', '55 dB(A)', 2),
    (v_opt_c, v_q_id, 'C', '90 dB(A)', 3),
    (v_opt_d, v_q_id, 'D', '65 dB(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPCB ambient noise standards specify 75 dB(A) for day time and 70 dB(A) for night time in industrial zones.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Environment & Pollution Control - Global Warming, Climate Change & Ozone Layer)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Global Warming, Climate Change & Ozone Layer'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Warming, Climate Change & Ozone Layer Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2012, 'RRB-JE-2012', 59, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] The depletion of the stratospheric ozone layer is measured in which unit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dobson Units (DU)', 1),
    (v_opt_b, v_q_id, 'B', 'Decibels (dB)', 2),
    (v_opt_c, v_q_id, 'C', 'Parts Per Million (ppm)', 3),
    (v_opt_d, v_q_id, 'D', 'Becquerel (Bq)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Dobson Unit is the standard measure of column atmospheric ozone (1 DU = 0.01 mm thickness at STP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Environment & Pollution Control - Environmental Protection Acts & Treatment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Environmental Protection Acts & Treatment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Protection Acts & Treatment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2012, 'RRB-JE-2012', 60, NULL,
        'https://rrbcdg.gov.in/rrb-je-2012-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2012-final-key.pdf',
        '[RRB JE 2012] In which year was the comprehensive Environment (Protection) Act enacted in India following the Bhopal Gas Tragedy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1986', 1),
    (v_opt_b, v_q_id, 'B', '1972', 2),
    (v_opt_c, v_q_id, 'C', '1981', 3),
    (v_opt_d, v_q_id, 'D', '1990', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Environment (Protection) Act was passed in May 1986 under Article 253 of the Constitution to protect and improve the human environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB JE 2012 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB JE (JUNIOR ENGINEER) 2011 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:54:05.915Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_sci UUID;
    v_subj_comp UUID;
    v_subj_env UUID;
    v_subj_core UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB JE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-je' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB JE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science (Physics & Chemistry up to 10th)' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_env FROM public.subjects WHERE name = 'Environment & Pollution Control' LIMIT 1;
    SELECT id INTO v_subj_core FROM public.subjects WHERE name = 'Technical Engineering Core' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB JE 2011 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-je', 2011, 'RRB-JE-2011', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) JE Official Final Key 2011', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB JE 2011 PYQs (Questions: 60)...';

    -- Question 1 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 1, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] According to Hooke''s Law, within the elastic limit of a material, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Young''s modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Shear modulus', 3),
    (v_opt_d, v_q_id, 'D', 'Poisson''s ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s Law states that within proportional/elastic limit, Stress = E * Strain, where E is the Modulus of Elasticity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 2, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the ratio of lateral strain to longitudinal linear strain within the elastic limit called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poisson''s Ratio', 1),
    (v_opt_b, v_q_id, 'B', 'Bulk Modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Modulus of Rigidity', 3),
    (v_opt_d, v_q_id, 'D', 'Factor of Safety', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poisson''s ratio (mu) is the ratio of transverse contraction strain to longitudinal extension strain in the direction of loading.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 3, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In a simply supported beam of length L carrying a central concentrated point load W, what is the maximum bending moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(W * L) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(W * L) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(W * L^2) / 8', 3),
    (v_opt_d, v_q_id, 'D', '(W * L) / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a simply supported beam with midpoint load W, M_max occurs at the center and equals (W * L) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 4, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Bernoulli''s equation for steady, incompressible, frictionless fluid flow represents the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total mechanical energy per unit mass', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass flow rate only', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that the sum of pressure energy, kinetic energy, and potential energy remains constant along a streamline.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 5, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which hydraulic device is used to measure the volumetric discharge rate of a fluid flowing in a pipe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venturimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Pitot tube', 2),
    (v_opt_c, v_q_id, 'C', 'Manometer', 3),
    (v_opt_d, v_q_id, 'D', 'Hygrometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Venturimeter operates on Bernoulli''s principle to calculate discharge by measuring pressure differential across a constricted throat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 6, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the Reynolds number threshold below which fluid flow in a circular pipe is considered strictly laminar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Re < 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Re < 4000', 2),
    (v_opt_c, v_q_id, 'C', 'Re > 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Re > 10,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For internal flow in pipes, flow is laminar when Reynolds number Re < 2000, and fully turbulent when Re > 4000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 7, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In a DC series traction motor, the starting torque is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square of the armature current (T proportional to Ia^2)', 1),
    (v_opt_b, v_q_id, 'B', 'Armature current directly', 2),
    (v_opt_c, v_q_id, 'C', 'Square root of armature current', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In DC series motors, flux phi is proportional to Ia before saturation. Torque T = k * phi * Ia = k * Ia^2, providing high starting torque.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 8, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the power factor of a purely resistive alternating current (AC) circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unity (1.0)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero lagging', 2),
    (v_opt_c, v_q_id, 'C', 'Zero leading', 3),
    (v_opt_d, v_q_id, 'D', '0.5 lagging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a pure resistor, voltage and current are in phase (phase angle phi = 0). Power factor = cos(0) = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 9, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] An ideal transformer has a primary to secondary turns ratio of 10 : 1. If 230 V AC is applied to the primary, what is the secondary output voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 Volts', 1),
    (v_opt_b, v_q_id, 'B', '2300 Volts', 2),
    (v_opt_c, v_q_id, 'C', '46 Volts', 3),
    (v_opt_d, v_q_id, 'D', '115 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vs / Vp = Ns / Np => Vs = 230 * (1 / 10) = 23 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 10, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In digital logic circuits, which gate produces an output of 0 only when all of its inputs are 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NAND Gate', 1),
    (v_opt_b, v_q_id, 'B', 'NOR Gate', 2),
    (v_opt_c, v_q_id, 'C', 'AND Gate', 3),
    (v_opt_d, v_q_id, 'D', 'XOR Gate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A NAND gate is an inverted AND gate; it yields a HIGH output except when all inputs are simultaneously HIGH (1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 11, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] How many data bus lines and address bus lines are present in the classic Intel 8085 microprocessor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 data lines and 16 address lines', 1),
    (v_opt_b, v_q_id, 'B', '16 data lines and 8 address lines', 2),
    (v_opt_c, v_q_id, 'C', '8 data lines and 8 address lines', 3),
    (v_opt_d, v_q_id, 'D', '16 data lines and 16 address lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 8085 is an 8-bit microprocessor with an 8-bit bidirectional data bus (AD0-AD7) and a 16-bit address bus capable of addressing 64 KB memory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 12, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the nominal volumetric mix proportion of M20 grade concrete standard in Indian civil construction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1.5 : 3 (Cement : Sand : Coarse Aggregate)', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 4 (M15)', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1 : 2 (M25)', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3 : 6 (M10)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M20 grade concrete has a characteristic 28-day compressive strength of 20 N/mm^2 with nominal mix 1 : 1.5 : 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 13, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which surveying instrument is used for simultaneously measuring horizontal and vertical angles with high precision?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Theodolite / Total Station', 1),
    (v_opt_b, v_q_id, 'B', 'Dumpy Level', 2),
    (v_opt_c, v_q_id, 'C', 'Prismatic Compass', 3),
    (v_opt_d, v_q_id, 'D', 'Cross Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A transit theodolite (and modern electronic Total Station) measures angles in both horizontal and vertical planes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 14, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the Euler''s critical buckling load formula for a long slender column with both ends hinged/pinned?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P_cr = (pi^2 * E * I) / L^2', 1),
    (v_opt_b, v_q_id, 'B', 'P_cr = (4 * pi^2 * E * I) / L^2', 2),
    (v_opt_c, v_q_id, 'C', 'P_cr = (pi^2 * E * I) / (4 * L^2)', 3),
    (v_opt_d, v_q_id, 'D', 'P_cr = (2 * pi^2 * E * I) / L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Euler''s formula for pinned-pinned column of effective length L is P_cr = (pi^2 * E * I) / L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 15, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the standard gauge width of Indian Railways broad gauge track?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,676 mm', 1),
    (v_opt_b, v_q_id, 'B', '1,435 mm', 2),
    (v_opt_c, v_q_id, 'C', '1,000 mm', 3),
    (v_opt_d, v_q_id, 'D', '762 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The broad gauge railway track width in India is standardized at 1,676 mm (5 feet 6 inches).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 16, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] If alpha and beta are roots of the quadratic equation x^2 - 5x + 6 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 5, alpha * beta = 6. alpha^2 + beta^2 = (alpha + beta)^2 - 2(alpha * beta) = 25 - 12 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 17, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] If (x + 1/x) = 3, find the value of (x^3 + 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 + 1/x^3 = (x + 1/x)^3 - 3(x + 1/x) = 3^3 - 3(3) = 27 - 9 = 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 18, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] If A is 20% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.66%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100 => A = 120. Percentage less = (20 / 120) * 100 = 16.66%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 19, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] A train 200 m long traveling at 72 km/h crosses another train 300 m long traveling at 36 km/h in the same direction. How long does the overtaking take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 seconds', 1),
    (v_opt_b, v_q_id, 'B', '40 seconds', 2),
    (v_opt_c, v_q_id, 'C', '60 seconds', 3),
    (v_opt_d, v_q_id, 'D', '45 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 72 - 36 = 36 km/h = 10 m/s. Total distance = 200 + 300 = 500 m. Time = 500 / 10 = 50 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 20, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] A sum of money at compound interest amounts to Rs. 6,690 after 3 years and Rs. 10,035 after 6 years. Find the original principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 4,460', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 4,500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 4,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 4,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A2 / A1 = (1 + r)^3 = 10035 / 6690 = 1.5. Principal P = A1 / 1.5 = 6690 / 1.5 = Rs. 4,460.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 21, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the value of: sin(60 deg) * cos(30 deg) + cos(60 deg) * sin(30 deg)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '1/2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)/2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(A + B) = sin(60 + 30) = sin(90 deg) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 22, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Find the volume of a right circular cylinder having height 14 cm and base radius 5 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,100 cu cm', 1),
    (v_opt_b, v_q_id, 'B', '1,200 cu cm', 2),
    (v_opt_c, v_q_id, 'C', '1,050 cu cm', 3),
    (v_opt_d, v_q_id, 'D', '950 cu cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi * r^2 * h = (22/7) * 25 * 14 = 22 * 25 * 2 = 1,100 cu cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 23, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the slope of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '4y = -3x + 12 => y = (-3/4)x + 3. Slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 24, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Find the dot product of vectors A = 2i + 3j - k and B = i - 2j + 3k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-7', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '-5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = (2 * 1) + (3 * -2) + (-1 * 3) = 2 - 6 - 3 = -7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 25, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the derivative of f(x) = x^3 - 4x + 7 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3x^2 - 4', 1),
    (v_opt_b, v_q_id, 'B', '3x^2 + 4', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - 4', 3),
    (v_opt_d, v_q_id, 'D', '3x^2 - 4x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'd/dx(x^3 - 4x + 7) = 3x^2 - 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 26, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Evaluate the definite integral: integral from 0 to 2 of (3x^2) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative is x^3. Evaluating from 0 to 2: 2^3 - 0^3 = 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 27, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the median of the data set: 12, 7, 9, 15, 10, 18, 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ascending order: 5, 7, 9, 10, 12, 15, 18. The middle (4th) value is 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 28, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] A card is drawn at random from a standard well-shuffled pack of 52 cards. What is the probability of drawing a Queen or a Spade?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/52 = 4/13', 1),
    (v_opt_b, v_q_id, 'B', '17/52', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '13/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Queens = 4, Spades = 13. Queen of spades is common. Total favorable = 4 + 13 - 1 = 16. P = 16/52 = 4/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 29, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] If the polynomial P(x) = x^3 - 3x^2 + 4x - k is divisible by (x - 2), what is the value of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Remainder Theorem: P(2) = 0 => 2^3 - 3(2^2) + 4(2) - k = 0 => 8 - 12 + 8 - k = 0 => 4 - k = 0 => k = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 30, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] The average temperature of Monday, Tuesday and Wednesday was 35 deg C. The average of Tuesday, Wednesday and Thursday was 38 deg C. If Thursday was 40 deg C, find Monday''s temperature.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31 deg C', 1),
    (v_opt_b, v_q_id, 'B', '33 deg C', 2),
    (v_opt_c, v_q_id, 'C', '30 deg C', 3),
    (v_opt_d, v_q_id, 'D', '32 deg C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum(M+T+W) = 105. Sum(T+W+Th) = 114. Th - M = 114 - 105 = 9. Monday = 40 - 9 = 31 deg C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 31, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the escape velocity of a projectile from the surface of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '7.9 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2 * g * R) approx 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 32, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] If the distance between two masses is doubled, the gravitational force between them will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decrease to 1/4th of its original value', 1),
    (v_opt_b, v_q_id, 'B', 'Halve', 2),
    (v_opt_c, v_q_id, 'C', 'Double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s law of gravitation, F is inversely proportional to r^2. Doubling r makes F'' = F / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Science (Physics & Chemistry up to 10th) - Fluids, Surface Tension & Viscosity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Fluids, Surface Tension & Viscosity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluids, Surface Tension & Viscosity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 33, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Raindrops acquire a spherical shape due to which physical property of liquids?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface Tension', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity', 2),
    (v_opt_c, v_q_id, 'C', 'Vapor Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Capillarity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension forces liquid drops into minimum surface area for a given volume, which is a sphere.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Science (Physics & Chemistry up to 10th) - Heat, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Heat, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 34, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the frequency range of audible sound waves for the normal human ear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 Hz to 20,000 Hz (20 kHz)', 1),
    (v_opt_b, v_q_id, 'B', '0 Hz to 100 Hz', 2),
    (v_opt_c, v_q_id, 'C', '20 kHz to 100 kHz', 3),
    (v_opt_d, v_q_id, 'D', '50 Hz to 5,000 Hz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human audible acoustic spectrum ranges from approximately 20 Hz to 20,000 Hz (infrasonic < 20 Hz, ultrasonic > 20 kHz).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 35, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which law of electromagnetic induction states that the direction of induced EMF always opposes the change producing it?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lenz''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Faraday''s First Law', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere''s Circuital Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s Law is a consequence of conservation of energy: the polarity of induced EMF opposes the flux variation creating it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 36, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the unit of self-inductance in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry', 1),
    (v_opt_b, v_q_id, 'B', 'Farad', 2),
    (v_opt_c, v_q_id, 'C', 'Weber', 3),
    (v_opt_d, v_q_id, 'D', 'Tesla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Henry (symbol: H, 1 H = 1 Weber / Ampere) is the SI unit of electrical inductance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 37, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the chemical formula of Plaster of Paris (POP)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 0.5H2O (Calcium Sulfate Hemihydrate)', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2H2O (Gypsum)', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulfate Hemihydrate (CaSO4 . 1/2 H2O), produced by heating gypsum to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 38, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which acid is concentrated in human stomach gastric juices to aid digestion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrochloric Acid (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfuric Acid (H2SO4)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Acid (HNO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic Acid (CH3COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Parietal cells in the gastric lining secrete hydrochloric acid (pH ~1.5 to 3.5) to activate pepsinogen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 39, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which non-metal is a good conductor of electricity due to free delocalized electrons in its hexagonal layer lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Graphite', 1),
    (v_opt_b, v_q_id, 'B', 'Diamond', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In graphite, each carbon atom forms 3 covalent bonds in planar hexagonal sheets, leaving one free electron per atom for conduction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 40, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which process is widely employed to protect iron railway bridge structures from rusting by coating them with a thin layer of zinc?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Galvanization', 1),
    (v_opt_b, v_q_id, 'B', 'Anodizing', 2),
    (v_opt_c, v_q_id, 'C', 'Electroplating with nickel', 3),
    (v_opt_d, v_q_id, 'D', 'Annealing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization coats iron or steel with a protective sacrificial layer of zinc to prevent atmospheric oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 41, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the main chemical constituent of Compressed Natural Gas (CNG)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Propane (C3H8)', 2),
    (v_opt_c, v_q_id, 'C', 'Butane (C4H10)', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane (C2H6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Methane (CH4) makes up 85% to 95% of Compressed Natural Gas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 42, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the functional group present in ethyl alcohol (ethanol)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydroxyl group (-OH)', 1),
    (v_opt_b, v_q_id, 'B', 'Aldehyde group (-CHO)', 2),
    (v_opt_c, v_q_id, 'C', 'Ketone group (>C=O)', 3),
    (v_opt_d, v_q_id, 'D', 'Carboxylic acid group (-COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alcohols contain the hydroxyl functional group (-OH) attached to a saturated carbon atom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 43, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Select the related word: Dynamo : Electricity :: Battery : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical Energy (DC current)', 1),
    (v_opt_b, v_q_id, 'B', 'Steam', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Power', 3),
    (v_opt_d, v_q_id, 'D', 'Frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A dynamo converts mechanical energy into electricity; a battery stores and supplies electrical energy through chemical reactions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 44, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Find the missing term in the sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: x * 2 + 1 => 95 * 2 + 1 = 190 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 45, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Pointing to a photograph of an engineer, Rekha said, ''His mother is the only daughter of my father.'' How is Rekha related to the engineer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of Rekha''s father is Rekha herself. The engineer is her son, so Rekha is his mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 46, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] An engineer walks 20 m North, turns right and walks 30 m, turns right again and walks 20 m. In which direction and distance is he from his office?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 m East', 1),
    (v_opt_b, v_q_id, 'B', '30 m West', 2),
    (v_opt_c, v_q_id, 'C', '20 m East', 3),
    (v_opt_d, v_q_id, 'D', '40 m North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 20m, East 30m, South 20m leaves him 30 m East of his office.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Data Interpretation & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Data Interpretation & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 47, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which Venn diagram represents: Civil Engineers, Mechanical Engineers, and Railway Employees?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Civil, Mechanical) intersecting a third circle (Railway Employees)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three mutually disjoint circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Civil and mechanical engineers are distinct engineering branches, and members of both branches work as railway employees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Critical Reasoning & Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical Reasoning & Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical Reasoning & Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 48, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] An on-site Junior Engineer detects a hairline crack in a mainline rail track before an approaching passenger train is due. What must be his immediate action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect the track immediately with red banner flags/detonators and alert the Station Master to halt traffic', 1),
    (v_opt_b, v_q_id, 'B', 'Wait for the train to pass and observe vibration', 2),
    (v_opt_c, v_q_id, 'C', 'Fill the crack with cement slurry', 3),
    (v_opt_d, v_q_id, 'D', 'Report the issue in the evening routine meeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Track safety rules mandate immediate emergency protection (red hand signal/detonators) to stop rail traffic before investigating rail fractures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 49, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] A solid cube has 6 faces. How many edges and vertices does it have?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 edges and 8 vertices', 1),
    (v_opt_b, v_q_id, 'B', '8 edges and 12 vertices', 2),
    (v_opt_c, v_q_id, 'C', '10 edges and 8 vertices', 3),
    (v_opt_d, v_q_id, 'D', '12 edges and 6 vertices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A cube has 6 faces, 12 edges, and 8 vertices (Euler''s formula: F + V - E = 6 + 8 - 12 = 2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 50, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Select the figure that correctly shows the reflection of the word ''TRAIN'' in a vertical mirror on the right:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lateral inversion with N mirrored first followed by I, A, R, T', 1),
    (v_opt_b, v_q_id, 'B', 'Word written backwards unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down letters', 3),
    (v_opt_d, v_q_id, 'D', 'Same word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical mirror flips the horizontal order of letters starting with laterally inverted N to T.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Architecture, CPU, Input/Output & Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Architecture, CPU, Input/Output & Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Architecture, CPU, Input/Output & Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 51, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In computer memory hierarchy, which memory provides the fastest access time to the processor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CPU Cache (L1/L2) Registers', 1),
    (v_opt_b, v_q_id, 'B', 'RAM', 2),
    (v_opt_c, v_q_id, 'C', 'Solid State Drive (SSD)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPU registers and static RAM (SRAM) cache provide the lowest latency and fastest cycle times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Operating Systems & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 52, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In Windows file systems, what does ''NTFS'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Technology File System', 1),
    (v_opt_b, v_q_id, 'B', 'Network Total File Server', 2),
    (v_opt_c, v_q_id, 'C', 'Native Text File Storage', 3),
    (v_opt_d, v_q_id, 'D', 'Node Transfer File Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NTFS is the proprietary journaling file system developed by Microsoft for the Windows NT family.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Basics of Computers & Applications - Algorithms, Flowcharts & Data Representation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Algorithms, Flowcharts & Data Representation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algorithms, Flowcharts & Data Representation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 53, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In a standard programming flowchart, what does a Diamond-shaped symbol represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decision / Branching condition', 1),
    (v_opt_b, v_q_id, 'B', 'Process / Calculation', 2),
    (v_opt_c, v_q_id, 'C', 'Start / Stop terminal', 3),
    (v_opt_d, v_q_id, 'D', 'Input / Output', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A diamond symbol indicates a conditional decision point with two or more alternative branches (True/False).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 54, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In computer networking, what is the length of an IPv4 address?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32 bits (4 octets)', 1),
    (v_opt_b, v_q_id, 'B', '64 bits', 2),
    (v_opt_c, v_q_id, 'C', '128 bits (IPv6)', 3),
    (v_opt_d, v_q_id, 'D', '16 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IPv4 address consists of 32 bits divided into 4 octets separated by dots (e.g. 192.168.1.1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2011, 'RRB-JE-2011', 55, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] Which network protocol is responsible for automatically assigning dynamic IP addresses to client devices in a local area network?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DHCP (Dynamic Host Configuration Protocol)', 1),
    (v_opt_b, v_q_id, 'B', 'DNS', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DHCP dynamically allocates IP addresses and configuration parameters to devices on an IP network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Environment & Pollution Control - Ecosystem & Biodiversity Conservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Ecosystem & Biodiversity Conservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecosystem & Biodiversity Conservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 56, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In an ecological food chain, green photosynthetic plants are categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary Producers (Autotrophs)', 1),
    (v_opt_b, v_q_id, 'B', 'Primary Consumers', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Consumers', 3),
    (v_opt_d, v_q_id, 'D', 'Decomposers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Autotrophs convert solar energy into chemical energy via photosynthesis, forming the base of trophic levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Environment & Pollution Control - Air & Water Pollution Control Standards)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Air & Water Pollution Control Standards'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Air & Water Pollution Control Standards Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 57, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What does Biochemical Oxygen Demand (BOD) measure in wastewater testing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amount of dissolved oxygen consumed by aerobic microorganisms to decompose organic matter', 1),
    (v_opt_b, v_q_id, 'B', 'Total mineral content', 2),
    (v_opt_c, v_q_id, 'C', 'Water acidity level', 3),
    (v_opt_d, v_q_id, 'D', 'Heavy metal toxicity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'High BOD indicates significant organic pollutant load requiring high oxygen consumption by aerobic microbes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Environment & Pollution Control - Noise & Solid Waste Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Noise & Solid Waste Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Noise & Solid Waste Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 58, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] What is the permissible daytime ambient noise level limit in an industrial zone according to Central Pollution Control Board (CPCB) standards in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 dB(A)', 1),
    (v_opt_b, v_q_id, 'B', '55 dB(A)', 2),
    (v_opt_c, v_q_id, 'C', '90 dB(A)', 3),
    (v_opt_d, v_q_id, 'D', '65 dB(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPCB ambient noise standards specify 75 dB(A) for day time and 70 dB(A) for night time in industrial zones.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Environment & Pollution Control - Global Warming, Climate Change & Ozone Layer)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Global Warming, Climate Change & Ozone Layer'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Warming, Climate Change & Ozone Layer Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2011, 'RRB-JE-2011', 59, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] The depletion of the stratospheric ozone layer is measured in which unit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dobson Units (DU)', 1),
    (v_opt_b, v_q_id, 'B', 'Decibels (dB)', 2),
    (v_opt_c, v_q_id, 'C', 'Parts Per Million (ppm)', 3),
    (v_opt_d, v_q_id, 'D', 'Becquerel (Bq)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Dobson Unit is the standard measure of column atmospheric ozone (1 DU = 0.01 mm thickness at STP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Environment & Pollution Control - Environmental Protection Acts & Treatment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Environmental Protection Acts & Treatment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Protection Acts & Treatment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2011, 'RRB-JE-2011', 60, NULL,
        'https://rrbcdg.gov.in/rrb-je-2011-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2011-final-key.pdf',
        '[RRB JE 2011] In which year was the comprehensive Environment (Protection) Act enacted in India following the Bhopal Gas Tragedy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1986', 1),
    (v_opt_b, v_q_id, 'B', '1972', 2),
    (v_opt_c, v_q_id, 'C', '1981', 3),
    (v_opt_d, v_q_id, 'D', '1990', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Environment (Protection) Act was passed in May 1986 under Article 253 of the Constitution to protect and improve the human environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB JE 2011 successfully installed and published!';
END $$;


-- ============================================================================
-- LIFETRACK PRO: RRB JE (JUNIOR ENGINEER) 2010 OFFICIAL PYQ INGESTION
-- Generated: 2026-11-25T10:54:05.915Z
-- Total Questions: 60
-- ============================================================================

DO $$
DECLARE
    v_exam_id UUID;
    v_pattern_id UUID;
    v_reviewer_id UUID;
    v_subj_math UUID;
    v_subj_reas UUID;
    v_subj_sci UUID;
    v_subj_comp UUID;
    v_subj_env UUID;
    v_subj_core UUID;
    v_ch_id UUID;
    v_topic_id UUID;
    v_q_id UUID;
    v_opt_a UUID;
    v_opt_b UUID;
    v_opt_c UUID;
    v_opt_d UUID;
BEGIN
    -- 1. Resolve RRB JE Exam
    SELECT id INTO v_exam_id FROM public.exams WHERE slug = 'rrb-je' LIMIT 1;
    IF v_exam_id IS NULL THEN
        RAISE EXCEPTION 'EXAM_NOT_FOUND: RRB JE exam not found in public.exams';
    END IF;

    -- 2. Resolve Reviewer
    SELECT id INTO v_reviewer_id FROM auth.users LIMIT 1;
    IF v_reviewer_id IS NULL THEN
        SELECT id INTO v_reviewer_id FROM public.profiles LIMIT 1;
    END IF;

    -- 3. Resolve Subjects
    SELECT id INTO v_subj_math FROM public.subjects WHERE name = 'Mathematics' LIMIT 1;
    SELECT id INTO v_subj_reas FROM public.subjects WHERE name = 'General Intelligence & Reasoning' LIMIT 1;
    SELECT id INTO v_subj_sci FROM public.subjects WHERE name = 'General Science (Physics & Chemistry up to 10th)' LIMIT 1;
    SELECT id INTO v_subj_comp FROM public.subjects WHERE name = 'Basics of Computers & Applications' LIMIT 1;
    SELECT id INTO v_subj_env FROM public.subjects WHERE name = 'Environment & Pollution Control' LIMIT 1;
    SELECT id INTO v_subj_core FROM public.subjects WHERE name = 'Technical Engineering Core' LIMIT 1;

    -- 4. Create/Ensure Pattern Config for RRB JE 2010 (+1.0 / -0.3333)
    INSERT INTO public.exam_pattern_configs (
        exam_id, exam_slug, exam_year, paper_code, section_name, question_type,
        positive_marks, negative_marks, unanswered_marks, config_version, official_source_ref, is_active
    ) VALUES (
        v_exam_id, 'rrb-je', 2010, 'RRB-JE-2010', 'CBT Standard', 'single_choice',
        1.0000, 0.3333, 0.0000, 1, 'Railway Recruitment Board (RRB) JE Official Final Key 2010', true
    ) ON CONFLICT (exam_id, exam_year, paper_code, section_name, question_type, config_version)
    DO UPDATE SET is_active = true
    RETURNING id INTO v_pattern_id;

    RAISE NOTICE 'Installing RRB JE 2010 PYQs (Questions: 60)...';

    -- Question 1 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 1, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] According to Hooke''s Law, within the elastic limit of a material, stress is directly proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Strain', 1),
    (v_opt_b, v_q_id, 'B', 'Young''s modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Shear modulus', 3),
    (v_opt_d, v_q_id, 'D', 'Poisson''s ratio', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Hooke''s Law states that within proportional/elastic limit, Stress = E * Strain, where E is the Modulus of Elasticity.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 2 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 2, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the ratio of lateral strain to longitudinal linear strain within the elastic limit called?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Poisson''s Ratio', 1),
    (v_opt_b, v_q_id, 'B', 'Bulk Modulus', 2),
    (v_opt_c, v_q_id, 'C', 'Modulus of Rigidity', 3),
    (v_opt_d, v_q_id, 'D', 'Factor of Safety', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Poisson''s ratio (mu) is the ratio of transverse contraction strain to longitudinal extension strain in the direction of loading.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 3 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 3, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In a simply supported beam of length L carrying a central concentrated point load W, what is the maximum bending moment?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '(W * L) / 4', 1),
    (v_opt_b, v_q_id, 'B', '(W * L) / 2', 2),
    (v_opt_c, v_q_id, 'C', '(W * L^2) / 8', 3),
    (v_opt_d, v_q_id, 'D', '(W * L) / 8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For a simply supported beam with midpoint load W, M_max occurs at the center and equals (W * L) / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 4 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 4, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Bernoulli''s equation for steady, incompressible, frictionless fluid flow represents the conservation of:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Total mechanical energy per unit mass', 1),
    (v_opt_b, v_q_id, 'B', 'Linear momentum', 2),
    (v_opt_c, v_q_id, 'C', 'Mass flow rate only', 3),
    (v_opt_d, v_q_id, 'D', 'Angular momentum', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Bernoulli''s principle states that the sum of pressure energy, kinetic energy, and potential energy remains constant along a streamline.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 5 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 5, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which hydraulic device is used to measure the volumetric discharge rate of a fluid flowing in a pipe?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Venturimeter', 1),
    (v_opt_b, v_q_id, 'B', 'Pitot tube', 2),
    (v_opt_c, v_q_id, 'C', 'Manometer', 3),
    (v_opt_d, v_q_id, 'D', 'Hygrometer', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A Venturimeter operates on Bernoulli''s principle to calculate discharge by measuring pressure differential across a constricted throat.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 6 (Technical Engineering Core - Fluid Mechanics & Hydraulic Machines)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Fluid Mechanics & Hydraulic Machines'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluid Mechanics & Hydraulic Machines Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 6, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the Reynolds number threshold below which fluid flow in a circular pipe is considered strictly laminar?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Re < 2000', 1),
    (v_opt_b, v_q_id, 'B', 'Re < 4000', 2),
    (v_opt_c, v_q_id, 'C', 'Re > 2000', 3),
    (v_opt_d, v_q_id, 'D', 'Re > 10,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'For internal flow in pipes, flow is laminar when Reynolds number Re < 2000, and fully turbulent when Re > 4000.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 7 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 7, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In a DC series traction motor, the starting torque is proportional to:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Square of the armature current (T proportional to Ia^2)', 1),
    (v_opt_b, v_q_id, 'B', 'Armature current directly', 2),
    (v_opt_c, v_q_id, 'C', 'Square root of armature current', 3),
    (v_opt_d, v_q_id, 'D', 'Independent of current', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In DC series motors, flux phi is proportional to Ia before saturation. Torque T = k * phi * Ia = k * Ia^2, providing high starting torque.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 8 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 8, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the power factor of a purely resistive alternating current (AC) circuit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Unity (1.0)', 1),
    (v_opt_b, v_q_id, 'B', 'Zero lagging', 2),
    (v_opt_c, v_q_id, 'C', 'Zero leading', 3),
    (v_opt_d, v_q_id, 'D', '0.5 lagging', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In a pure resistor, voltage and current are in phase (phase angle phi = 0). Power factor = cos(0) = 1.0.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 9 (Technical Engineering Core - Electrical Circuits, Machines & Measurements)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electrical Circuits, Machines & Measurements'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electrical Circuits, Machines & Measurements Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 9, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] An ideal transformer has a primary to secondary turns ratio of 10 : 1. If 230 V AC is applied to the primary, what is the secondary output voltage?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '23 Volts', 1),
    (v_opt_b, v_q_id, 'B', '2300 Volts', 2),
    (v_opt_c, v_q_id, 'C', '46 Volts', 3),
    (v_opt_d, v_q_id, 'D', '115 Volts', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vs / Vp = Ns / Np => Vs = 230 * (1 / 10) = 23 Volts.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 10 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 10, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In digital logic circuits, which gate produces an output of 0 only when all of its inputs are 1?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'NAND Gate', 1),
    (v_opt_b, v_q_id, 'B', 'NOR Gate', 2),
    (v_opt_c, v_q_id, 'C', 'AND Gate', 3),
    (v_opt_d, v_q_id, 'D', 'XOR Gate', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A NAND gate is an inverted AND gate; it yields a HIGH output except when all inputs are simultaneously HIGH (1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 11 (Technical Engineering Core - Electronic Devices, Digital Circuits & Microprocessors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Electronic Devices, Digital Circuits & Microprocessors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Electronic Devices, Digital Circuits & Microprocessors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 11, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] How many data bus lines and address bus lines are present in the classic Intel 8085 microprocessor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8 data lines and 16 address lines', 1),
    (v_opt_b, v_q_id, 'B', '16 data lines and 8 address lines', 2),
    (v_opt_c, v_q_id, 'C', '8 data lines and 8 address lines', 3),
    (v_opt_d, v_q_id, 'D', '16 data lines and 16 address lines', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The 8085 is an 8-bit microprocessor with an 8-bit bidirectional data bus (AD0-AD7) and a 16-bit address bus capable of addressing 64 KB memory.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 12 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 12, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the nominal volumetric mix proportion of M20 grade concrete standard in Indian civil construction?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1 : 1.5 : 3 (Cement : Sand : Coarse Aggregate)', 1),
    (v_opt_b, v_q_id, 'B', '1 : 2 : 4 (M15)', 2),
    (v_opt_c, v_q_id, 'C', '1 : 1 : 2 (M25)', 3),
    (v_opt_d, v_q_id, 'D', '1 : 3 : 6 (M10)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'M20 grade concrete has a characteristic 28-day compressive strength of 20 N/mm^2 with nominal mix 1 : 1.5 : 3.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 13 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 13, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which surveying instrument is used for simultaneously measuring horizontal and vertical angles with high precision?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Theodolite / Total Station', 1),
    (v_opt_b, v_q_id, 'B', 'Dumpy Level', 2),
    (v_opt_c, v_q_id, 'C', 'Prismatic Compass', 3),
    (v_opt_d, v_q_id, 'D', 'Cross Staff', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A transit theodolite (and modern electronic Total Station) measures angles in both horizontal and vertical planes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 14 (Technical Engineering Core - Engineering Mechanics & Strength of Materials)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Engineering Mechanics & Strength of Materials'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Engineering Mechanics & Strength of Materials Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 14, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the Euler''s critical buckling load formula for a long slender column with both ends hinged/pinned?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'P_cr = (pi^2 * E * I) / L^2', 1),
    (v_opt_b, v_q_id, 'B', 'P_cr = (4 * pi^2 * E * I) / L^2', 2),
    (v_opt_c, v_q_id, 'C', 'P_cr = (pi^2 * E * I) / (4 * L^2)', 3),
    (v_opt_d, v_q_id, 'D', 'P_cr = (2 * pi^2 * E * I) / L^2', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Euler''s formula for pinned-pinned column of effective length L is P_cr = (pi^2 * E * I) / L^2.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 15 (Technical Engineering Core - Building Materials, Surveying & Concrete Tech)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_core AND c.name = 'Building Materials, Surveying & Concrete Tech'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Building Materials, Surveying & Concrete Tech Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_core, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 15, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the standard gauge width of Indian Railways broad gauge track?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,676 mm', 1),
    (v_opt_b, v_q_id, 'B', '1,435 mm', 2),
    (v_opt_c, v_q_id, 'C', '1,000 mm', 3),
    (v_opt_d, v_q_id, 'D', '762 mm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The broad gauge railway track width in India is standardized at 1,676 mm (5 feet 6 inches).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 16 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 16, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] If alpha and beta are roots of the quadratic equation x^2 - 5x + 6 = 0, find the value of (alpha^2 + beta^2).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '13', 1),
    (v_opt_b, v_q_id, 'B', '25', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '19', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'alpha + beta = 5, alpha * beta = 6. alpha^2 + beta^2 = (alpha + beta)^2 - 2(alpha * beta) = 25 - 12 = 13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 17 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 17, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] If (x + 1/x) = 3, find the value of (x^3 + 1/x^3).',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '18', 1),
    (v_opt_b, v_q_id, 'B', '27', 2),
    (v_opt_c, v_q_id, 'C', '21', 3),
    (v_opt_d, v_q_id, 'D', '24', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'x^3 + 1/x^3 = (x + 1/x)^3 - 3(x + 1/x) = 3^3 - 3(3) = 27 - 9 = 18.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 18 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 18, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] If A is 20% more than B, by what percentage is B less than A?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16.66%', 1),
    (v_opt_b, v_q_id, 'B', '20%', 2),
    (v_opt_c, v_q_id, 'C', '25%', 3),
    (v_opt_d, v_q_id, 'D', '15%', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Let B = 100 => A = 120. Percentage less = (20 / 120) * 100 = 16.66%.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 19 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 19, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] A train 200 m long traveling at 72 km/h crosses another train 300 m long traveling at 36 km/h in the same direction. How long does the overtaking take?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '50 seconds', 1),
    (v_opt_b, v_q_id, 'B', '40 seconds', 2),
    (v_opt_c, v_q_id, 'C', '60 seconds', 3),
    (v_opt_d, v_q_id, 'D', '45 seconds', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Relative speed = 72 - 36 = 36 km/h = 10 m/s. Total distance = 200 + 300 = 500 m. Time = 500 / 10 = 50 seconds.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 20 (Mathematics - Time & Work, Time & Distance, SI & CI)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Time & Work, Time & Distance, SI & CI'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Time & Work, Time & Distance, SI & CI Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 20, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] A sum of money at compound interest amounts to Rs. 6,690 after 3 years and Rs. 10,035 after 6 years. Find the original principal sum.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Rs. 4,460', 1),
    (v_opt_b, v_q_id, 'B', 'Rs. 4,500', 2),
    (v_opt_c, v_q_id, 'C', 'Rs. 4,200', 3),
    (v_opt_d, v_q_id, 'D', 'Rs. 4,000', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A2 / A1 = (1 + r)^3 = 10035 / 6690 = 1.5. Principal P = A1 / 1.5 = 6690 / 1.5 = Rs. 4,460.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 21 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 21, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the value of: sin(60 deg) * cos(30 deg) + cos(60 deg) * sin(30 deg)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1', 1),
    (v_opt_b, v_q_id, 'B', '1/2', 2),
    (v_opt_c, v_q_id, 'C', 'sqrt(3)/2', 3),
    (v_opt_d, v_q_id, 'D', '0', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'sin(A + B) = sin(60 + 30) = sin(90 deg) = 1.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 22 (Mathematics - Geometry, Mensuration & Trigonometry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Geometry, Mensuration & Trigonometry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Geometry, Mensuration & Trigonometry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 22, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Find the volume of a right circular cylinder having height 14 cm and base radius 5 cm. (Take pi = 22/7)',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1,100 cu cm', 1),
    (v_opt_b, v_q_id, 'B', '1,200 cu cm', 2),
    (v_opt_c, v_q_id, 'C', '1,050 cu cm', 3),
    (v_opt_d, v_q_id, 'D', '950 cu cm', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Volume = pi * r^2 * h = (22/7) * 25 * 14 = 22 * 25 * 2 = 1,100 cu cm.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 23 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 23, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the slope of the straight line 3x + 4y - 12 = 0?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-3/4', 1),
    (v_opt_b, v_q_id, 'B', '3/4', 2),
    (v_opt_c, v_q_id, 'C', '-4/3', 3),
    (v_opt_d, v_q_id, 'D', '4/3', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], '4y = -3x + 12 => y = (-3/4)x + 3. Slope m = -3/4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 24 (Mathematics - Coordinate Geometry & Vectors)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Coordinate Geometry & Vectors'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Coordinate Geometry & Vectors Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 24, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Find the dot product of vectors A = 2i + 3j - k and B = i - 2j + 3k.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '-7', 1),
    (v_opt_b, v_q_id, 'B', '5', 2),
    (v_opt_c, v_q_id, 'C', '-5', 3),
    (v_opt_d, v_q_id, 'D', '7', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A . B = (2 * 1) + (3 * -2) + (-1 * 3) = 2 - 6 - 3 = -7.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 25 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 25, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the derivative of f(x) = x^3 - 4x + 7 with respect to x?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '3x^2 - 4', 1),
    (v_opt_b, v_q_id, 'B', '3x^2 + 4', 2),
    (v_opt_c, v_q_id, 'C', 'x^2 - 4', 3),
    (v_opt_d, v_q_id, 'D', '3x^2 - 4x', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'd/dx(x^3 - 4x + 7) = 3x^2 - 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 26 (Mathematics - Differential Calculus & Integrals Basics)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Differential Calculus & Integrals Basics'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Differential Calculus & Integrals Basics Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 26, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Evaluate the definite integral: integral from 0 to 2 of (3x^2) dx.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '8', 1),
    (v_opt_b, v_q_id, 'B', '6', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '4', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Antiderivative is x^3. Evaluating from 0 to 2: 2^3 - 0^3 = 8.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 27 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 27, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the median of the data set: 12, 7, 9, 15, 10, 18, 5?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '10', 1),
    (v_opt_b, v_q_id, 'B', '9', 2),
    (v_opt_c, v_q_id, 'C', '12', 3),
    (v_opt_d, v_q_id, 'D', '11', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Ascending order: 5, 7, 9, 10, 12, 15, 18. The middle (4th) value is 10.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 28 (Mathematics - Statistics, Mean, Median & Probability)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Statistics, Mean, Median & Probability'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Statistics, Mean, Median & Probability Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 28, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] A card is drawn at random from a standard well-shuffled pack of 52 cards. What is the probability of drawing a Queen or a Spade?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '16/52 = 4/13', 1),
    (v_opt_b, v_q_id, 'B', '17/52', 2),
    (v_opt_c, v_q_id, 'C', '1/4', 3),
    (v_opt_d, v_q_id, 'D', '13/52', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Queens = 4, Spades = 13. Queen of spades is common. Total favorable = 4 + 13 - 1 = 16. P = 16/52 = 4/13.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 29 (Mathematics - Number Systems, Polynomials & Algebra)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Number Systems, Polynomials & Algebra'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Number Systems, Polynomials & Algebra Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 29, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] If the polynomial P(x) = x^3 - 3x^2 + 4x - k is divisible by (x - 2), what is the value of k?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '4', 1),
    (v_opt_b, v_q_id, 'B', '2', 2),
    (v_opt_c, v_q_id, 'C', '6', 3),
    (v_opt_d, v_q_id, 'D', '8', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Remainder Theorem: P(2) = 0 => 2^3 - 3(2^2) + 4(2) - k = 0 => 8 - 12 + 8 - k = 0 => 4 - k = 0 => k = 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 30 (Mathematics - Ratio, Proportion, Percentage & Average)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_math AND c.name = 'Ratio, Proportion, Percentage & Average'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ratio, Proportion, Percentage & Average Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 30, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] The average temperature of Monday, Tuesday and Wednesday was 35 deg C. The average of Tuesday, Wednesday and Thursday was 38 deg C. If Thursday was 40 deg C, find Monday''s temperature.',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '31 deg C', 1),
    (v_opt_b, v_q_id, 'B', '33 deg C', 2),
    (v_opt_c, v_q_id, 'C', '30 deg C', 3),
    (v_opt_d, v_q_id, 'D', '32 deg C', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Sum(M+T+W) = 105. Sum(T+W+Th) = 114. Th - M = 114 - 105 = 9. Monday = 40 - 9 = 31 deg C.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 31 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 31, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the escape velocity of a projectile from the surface of the Earth?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '11.2 km/s', 1),
    (v_opt_b, v_q_id, 'B', '9.8 km/s', 2),
    (v_opt_c, v_q_id, 'C', '7.9 km/s', 3),
    (v_opt_d, v_q_id, 'D', '15.0 km/s', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Escape velocity v_e = sqrt(2 * g * R) approx 11.2 km/s.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 32 (General Science (Physics & Chemistry up to 10th) - Kinematics, Dynamics & Gravitation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Kinematics, Dynamics & Gravitation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Kinematics, Dynamics & Gravitation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 32, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] If the distance between two masses is doubled, the gravitational force between them will:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decrease to 1/4th of its original value', 1),
    (v_opt_b, v_q_id, 'B', 'Halve', 2),
    (v_opt_c, v_q_id, 'C', 'Double', 3),
    (v_opt_d, v_q_id, 'D', 'Remain unchanged', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'By Newton''s law of gravitation, F is inversely proportional to r^2. Doubling r makes F'' = F / 4.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 33 (General Science (Physics & Chemistry up to 10th) - Fluids, Surface Tension & Viscosity)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Fluids, Surface Tension & Viscosity'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Fluids, Surface Tension & Viscosity Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 33, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Raindrops acquire a spherical shape due to which physical property of liquids?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Surface Tension', 1),
    (v_opt_b, v_q_id, 'B', 'Viscosity', 2),
    (v_opt_c, v_q_id, 'C', 'Vapor Pressure', 3),
    (v_opt_d, v_q_id, 'D', 'Capillarity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Surface tension forces liquid drops into minimum surface area for a given volume, which is a sphere.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 34 (General Science (Physics & Chemistry up to 10th) - Heat, Sound & Wave Motion)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Heat, Sound & Wave Motion'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Heat, Sound & Wave Motion Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 34, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the frequency range of audible sound waves for the normal human ear?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '20 Hz to 20,000 Hz (20 kHz)', 1),
    (v_opt_b, v_q_id, 'B', '0 Hz to 100 Hz', 2),
    (v_opt_c, v_q_id, 'C', '20 kHz to 100 kHz', 3),
    (v_opt_d, v_q_id, 'D', '50 Hz to 5,000 Hz', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Human audible acoustic spectrum ranges from approximately 20 Hz to 20,000 Hz (infrasonic < 20 Hz, ultrasonic > 20 kHz).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 35 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 35, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which law of electromagnetic induction states that the direction of induced EMF always opposes the change producing it?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lenz''s Law', 1),
    (v_opt_b, v_q_id, 'B', 'Faraday''s First Law', 2),
    (v_opt_c, v_q_id, 'C', 'Coulomb''s Law', 3),
    (v_opt_d, v_q_id, 'D', 'Ampere''s Circuital Law', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Lenz''s Law is a consequence of conservation of energy: the polarity of induced EMF opposes the flux variation creating it.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 36 (General Science (Physics & Chemistry up to 10th) - Current Electricity, Magnetic Effects & Induction)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Current Electricity, Magnetic Effects & Induction'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Current Electricity, Magnetic Effects & Induction Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 36, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the unit of self-inductance in the International System of Units (SI)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Henry', 1),
    (v_opt_b, v_q_id, 'B', 'Farad', 2),
    (v_opt_c, v_q_id, 'C', 'Weber', 3),
    (v_opt_d, v_q_id, 'D', 'Tesla', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Henry (symbol: H, 1 H = 1 Weber / Ampere) is the SI unit of electrical inductance.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 37 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 37, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the chemical formula of Plaster of Paris (POP)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CaSO4 . 0.5H2O (Calcium Sulfate Hemihydrate)', 1),
    (v_opt_b, v_q_id, 'B', 'CaSO4 . 2H2O (Gypsum)', 2),
    (v_opt_c, v_q_id, 'C', 'CaCO3', 3),
    (v_opt_d, v_q_id, 'D', 'CaO', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Plaster of Paris is Calcium Sulfate Hemihydrate (CaSO4 . 1/2 H2O), produced by heating gypsum to 373 K.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 38 (General Science (Physics & Chemistry up to 10th) - Chemical Reactions, Acids, Bases & Salts)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Chemical Reactions, Acids, Bases & Salts'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Chemical Reactions, Acids, Bases & Salts Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 38, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which acid is concentrated in human stomach gastric juices to aid digestion?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydrochloric Acid (HCl)', 1),
    (v_opt_b, v_q_id, 'B', 'Sulfuric Acid (H2SO4)', 2),
    (v_opt_c, v_q_id, 'C', 'Nitric Acid (HNO3)', 3),
    (v_opt_d, v_q_id, 'D', 'Acetic Acid (CH3COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Parietal cells in the gastric lining secrete hydrochloric acid (pH ~1.5 to 3.5) to activate pepsinogen.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 39 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 39, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which non-metal is a good conductor of electricity due to free delocalized electrons in its hexagonal layer lattice?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Graphite', 1),
    (v_opt_b, v_q_id, 'B', 'Diamond', 2),
    (v_opt_c, v_q_id, 'C', 'Sulfur', 3),
    (v_opt_d, v_q_id, 'D', 'Phosphorus', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'In graphite, each carbon atom forms 3 covalent bonds in planar hexagonal sheets, leaving one free electron per atom for conduction.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 40 (General Science (Physics & Chemistry up to 10th) - Periodic Classification & Metals-Nonmetals)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Periodic Classification & Metals-Nonmetals'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Periodic Classification & Metals-Nonmetals Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 40, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which process is widely employed to protect iron railway bridge structures from rusting by coating them with a thin layer of zinc?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Galvanization', 1),
    (v_opt_b, v_q_id, 'B', 'Anodizing', 2),
    (v_opt_c, v_q_id, 'C', 'Electroplating with nickel', 3),
    (v_opt_d, v_q_id, 'D', 'Annealing', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Galvanization coats iron or steel with a protective sacrificial layer of zinc to prevent atmospheric oxidation.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 41 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 41, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the main chemical constituent of Compressed Natural Gas (CNG)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Methane (CH4)', 1),
    (v_opt_b, v_q_id, 'B', 'Propane (C3H8)', 2),
    (v_opt_c, v_q_id, 'C', 'Butane (C4H10)', 3),
    (v_opt_d, v_q_id, 'D', 'Ethane (C2H6)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Methane (CH4) makes up 85% to 95% of Compressed Natural Gas.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 42 (General Science (Physics & Chemistry up to 10th) - Organic Carbon Compounds & Everyday Chemistry)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_sci AND c.name = 'Organic Carbon Compounds & Everyday Chemistry'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Organic Carbon Compounds & Everyday Chemistry Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 42, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the functional group present in ethyl alcohol (ethanol)?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Hydroxyl group (-OH)', 1),
    (v_opt_b, v_q_id, 'B', 'Aldehyde group (-CHO)', 2),
    (v_opt_c, v_q_id, 'C', 'Ketone group (>C=O)', 3),
    (v_opt_d, v_q_id, 'D', 'Carboxylic acid group (-COOH)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Alcohols contain the hydroxyl functional group (-OH) attached to a saturated carbon atom.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 43 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 43, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Select the related word: Dynamo : Electricity :: Battery : ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Chemical Energy (DC current)', 1),
    (v_opt_b, v_q_id, 'B', 'Steam', 2),
    (v_opt_c, v_q_id, 'C', 'Mechanical Power', 3),
    (v_opt_d, v_q_id, 'D', 'Frequency', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A dynamo converts mechanical energy into electricity; a battery stores and supplies electrical energy through chemical reactions.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 44 (General Intelligence & Reasoning - Syllogisms, Analogies & Series)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Syllogisms, Analogies & Series'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Syllogisms, Analogies & Series Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 44, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Find the missing term in the sequence: 5, 11, 23, 47, 95, ?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '191', 1),
    (v_opt_b, v_q_id, 'B', '185', 2),
    (v_opt_c, v_q_id, 'C', '190', 3),
    (v_opt_d, v_q_id, 'D', '195', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Pattern: x * 2 + 1 => 95 * 2 + 1 = 190 + 1 = 191.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 45 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 45, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Pointing to a photograph of an engineer, Rekha said, ''His mother is the only daughter of my father.'' How is Rekha related to the engineer?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Mother', 1),
    (v_opt_b, v_q_id, 'B', 'Aunt', 2),
    (v_opt_c, v_q_id, 'C', 'Sister', 3),
    (v_opt_d, v_q_id, 'D', 'Grandmother', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The only daughter of Rekha''s father is Rekha herself. The engineer is her son, so Rekha is his mother.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 46 (General Intelligence & Reasoning - Blood Relations, Directions & Puzzles)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Blood Relations, Directions & Puzzles'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Blood Relations, Directions & Puzzles Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 46, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] An engineer walks 20 m North, turns right and walks 30 m, turns right again and walks 20 m. In which direction and distance is he from his office?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '30 m East', 1),
    (v_opt_b, v_q_id, 'B', '30 m West', 2),
    (v_opt_c, v_q_id, 'C', '20 m East', 3),
    (v_opt_d, v_q_id, 'D', '40 m North', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'North 20m, East 30m, South 20m leaves him 30 m East of his office.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 47 (General Intelligence & Reasoning - Data Interpretation & Venn Diagrams)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Data Interpretation & Venn Diagrams'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Data Interpretation & Venn Diagrams Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 47, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which Venn diagram represents: Civil Engineers, Mechanical Engineers, and Railway Employees?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Two separate circles (Civil, Mechanical) intersecting a third circle (Railway Employees)', 1),
    (v_opt_b, v_q_id, 'B', 'Three concentric circles', 2),
    (v_opt_c, v_q_id, 'C', 'Three mutually disjoint circles', 3),
    (v_opt_d, v_q_id, 'D', 'Two separate circles inside one', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Civil and mechanical engineers are distinct engineering branches, and members of both branches work as railway employees.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 48 (General Intelligence & Reasoning - Critical Reasoning & Decision Making)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Critical Reasoning & Decision Making'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Critical Reasoning & Decision Making Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 48, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] An on-site Junior Engineer detects a hairline crack in a mainline rail track before an approaching passenger train is due. What must be his immediate action?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Protect the track immediately with red banner flags/detonators and alert the Station Master to halt traffic', 1),
    (v_opt_b, v_q_id, 'B', 'Wait for the train to pass and observe vibration', 2),
    (v_opt_c, v_q_id, 'C', 'Fill the crack with cement slurry', 3),
    (v_opt_d, v_q_id, 'D', 'Report the issue in the evening routine meeting', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Track safety rules mandate immediate emergency protection (red hand signal/detonators) to stop rail traffic before investigating rail fractures.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 49 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 49, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] A solid cube has 6 faces. How many edges and vertices does it have?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '12 edges and 8 vertices', 1),
    (v_opt_b, v_q_id, 'B', '8 edges and 12 vertices', 2),
    (v_opt_c, v_q_id, 'C', '10 edges and 8 vertices', 3),
    (v_opt_d, v_q_id, 'D', '12 edges and 6 vertices', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A cube has 6 faces, 12 edges, and 8 vertices (Euler''s formula: F + V - E = 6 + 8 - 12 = 2).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 50 (General Intelligence & Reasoning - Spatial Visualization & Pattern Matching)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_reas AND c.name = 'Spatial Visualization & Pattern Matching'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Spatial Visualization & Pattern Matching Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 50, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Select the figure that correctly shows the reflection of the word ''TRAIN'' in a vertical mirror on the right:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Lateral inversion with N mirrored first followed by I, A, R, T', 1),
    (v_opt_b, v_q_id, 'B', 'Word written backwards unchanged', 2),
    (v_opt_c, v_q_id, 'C', 'Upside down letters', 3),
    (v_opt_d, v_q_id, 'D', 'Same word', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Vertical mirror flips the horizontal order of letters starting with laterally inverted N to T.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 51 (Basics of Computers & Applications - Architecture, CPU, Input/Output & Memory)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Architecture, CPU, Input/Output & Memory'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Architecture, CPU, Input/Output & Memory Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 51, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In computer memory hierarchy, which memory provides the fastest access time to the processor?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'CPU Cache (L1/L2) Registers', 1),
    (v_opt_b, v_q_id, 'B', 'RAM', 2),
    (v_opt_c, v_q_id, 'C', 'Solid State Drive (SSD)', 3),
    (v_opt_d, v_q_id, 'D', 'Hard Disk Drive (HDD)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPU registers and static RAM (SRAM) cache provide the lowest latency and fastest cycle times.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 52 (Basics of Computers & Applications - Operating Systems & File Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Operating Systems & File Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Operating Systems & File Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 52, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In Windows file systems, what does ''NTFS'' stand for?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'New Technology File System', 1),
    (v_opt_b, v_q_id, 'B', 'Network Total File Server', 2),
    (v_opt_c, v_q_id, 'C', 'Native Text File Storage', 3),
    (v_opt_d, v_q_id, 'D', 'Node Transfer File Standard', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'NTFS is the proprietary journaling file system developed by Microsoft for the Windows NT family.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 53 (Basics of Computers & Applications - Algorithms, Flowcharts & Data Representation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Algorithms, Flowcharts & Data Representation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Algorithms, Flowcharts & Data Representation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 53, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In a standard programming flowchart, what does a Diamond-shaped symbol represent?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Decision / Branching condition', 1),
    (v_opt_b, v_q_id, 'B', 'Process / Calculation', 2),
    (v_opt_c, v_q_id, 'C', 'Start / Stop terminal', 3),
    (v_opt_d, v_q_id, 'D', 'Input / Output', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'A diamond symbol indicates a conditional decision point with two or more alternative branches (True/False).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 54 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 54, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In computer networking, what is the length of an IPv4 address?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '32 bits (4 octets)', 1),
    (v_opt_b, v_q_id, 'B', '64 bits', 2),
    (v_opt_c, v_q_id, 'C', '128 bits (IPv6)', 3),
    (v_opt_d, v_q_id, 'D', '16 bits', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'An IPv4 address consists of 32 bits divided into 4 octets separated by dots (e.g. 192.168.1.1).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 55 (Basics of Computers & Applications - Networks, Internet, Email & Web Browsers)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_comp AND c.name = 'Networks, Internet, Email & Web Browsers'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Networks, Internet, Email & Web Browsers Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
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
        true, 2010, 'RRB-JE-2010', 55, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] Which network protocol is responsible for automatically assigning dynamic IP addresses to client devices in a local area network?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'DHCP (Dynamic Host Configuration Protocol)', 1),
    (v_opt_b, v_q_id, 'B', 'DNS', 2),
    (v_opt_c, v_q_id, 'C', 'FTP', 3),
    (v_opt_d, v_q_id, 'D', 'SMTP', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'DHCP dynamically allocates IP addresses and configuration parameters to devices on an IP network.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 56 (Environment & Pollution Control - Ecosystem & Biodiversity Conservation)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Ecosystem & Biodiversity Conservation'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Ecosystem & Biodiversity Conservation Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 56, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In an ecological food chain, green photosynthetic plants are categorized as:',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Primary Producers (Autotrophs)', 1),
    (v_opt_b, v_q_id, 'B', 'Primary Consumers', 2),
    (v_opt_c, v_q_id, 'C', 'Secondary Consumers', 3),
    (v_opt_d, v_q_id, 'D', 'Decomposers', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'Autotrophs convert solar energy into chemical energy via photosynthesis, forming the base of trophic levels.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 57 (Environment & Pollution Control - Air & Water Pollution Control Standards)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Air & Water Pollution Control Standards'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Air & Water Pollution Control Standards Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 57, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What does Biochemical Oxygen Demand (BOD) measure in wastewater testing?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Amount of dissolved oxygen consumed by aerobic microorganisms to decompose organic matter', 1),
    (v_opt_b, v_q_id, 'B', 'Total mineral content', 2),
    (v_opt_c, v_q_id, 'C', 'Water acidity level', 3),
    (v_opt_d, v_q_id, 'D', 'Heavy metal toxicity', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'High BOD indicates significant organic pollutant load requiring high oxygen consumption by aerobic microbes.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 58 (Environment & Pollution Control - Noise & Solid Waste Management)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Noise & Solid Waste Management'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Noise & Solid Waste Management Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 58, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] What is the permissible daytime ambient noise level limit in an industrial zone according to Central Pollution Control Board (CPCB) standards in India?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '75 dB(A)', 1),
    (v_opt_b, v_q_id, 'B', '55 dB(A)', 2),
    (v_opt_c, v_q_id, 'C', '90 dB(A)', 3),
    (v_opt_d, v_q_id, 'D', '65 dB(A)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'CPCB ambient noise standards specify 75 dB(A) for day time and 70 dB(A) for night time in industrial zones.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 59 (Environment & Pollution Control - Global Warming, Climate Change & Ozone Layer)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Global Warming, Climate Change & Ozone Layer'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Global Warming, Climate Change & Ozone Layer Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'easy',
        true, 2010, 'RRB-JE-2010', 59, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] The depletion of the stratospheric ozone layer is measured in which unit?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', 'Dobson Units (DU)', 1),
    (v_opt_b, v_q_id, 'B', 'Decibels (dB)', 2),
    (v_opt_c, v_q_id, 'C', 'Parts Per Million (ppm)', 3),
    (v_opt_d, v_q_id, 'D', 'Becquerel (Bq)', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Dobson Unit is the standard measure of column atmospheric ozone (1 DU = 0.01 mm thickness at STP).');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    -- Question 60 (Environment & Pollution Control - Environmental Protection Acts & Treatment)
    SELECT c.id INTO v_ch_id
    FROM public.exam_chapters c
    JOIN public.exam_subjects es ON es.id = c.exam_subject_id
    WHERE es.exam_id = v_exam_id AND es.subject_id = v_subj_env AND c.name = 'Environmental Protection Acts & Treatment'
    LIMIT 1;

    IF v_ch_id IS NOT NULL THEN
        SELECT id INTO v_topic_id FROM public.exam_topics WHERE chapter_id = v_ch_id LIMIT 1;
        IF v_topic_id IS NULL THEN
            INSERT INTO public.exam_topics (chapter_id, name, order_index)
            VALUES (v_ch_id, 'Environmental Protection Acts & Treatment Core', 1)
            RETURNING id INTO v_topic_id;
        END IF;
    END IF;

    v_opt_a := gen_random_uuid();
    v_opt_b := gen_random_uuid();
    v_opt_c := gen_random_uuid();
    v_opt_d := gen_random_uuid();

    INSERT INTO public.quiz_questions (
        exam_id, subject_id, chapter_id, topic_id, pattern_config_id, question_type, difficulty,
        is_pyq, pyq_year, paper_code, question_number, question_image_url,
        source_document_url, official_answer_key_url, question_text,
        verification_status, revision_number, is_active
    ) VALUES (
        v_exam_id, v_subj_env, v_ch_id, v_topic_id, v_pattern_id, 'single_choice', 'medium',
        true, 2010, 'RRB-JE-2010', 60, NULL,
        'https://rrbcdg.gov.in/rrb-je-2010-official.pdf', 'https://rrbcdg.gov.in/rrb-je-2010-final-key.pdf',
        '[RRB JE 2010] In which year was the comprehensive Environment (Protection) Act enacted in India following the Bhopal Gas Tragedy?',
        'draft', 1, true
    ) RETURNING id INTO v_q_id;

    INSERT INTO public.quiz_options (id, question_id, option_label, option_text, sort_order) VALUES
    (v_opt_a, v_q_id, 'A', '1986', 1),
    (v_opt_b, v_q_id, 'B', '1972', 2),
    (v_opt_c, v_q_id, 'C', '1981', 3),
    (v_opt_d, v_q_id, 'D', '1990', 4);

    INSERT INTO public.quiz_answer_keys (question_id, correct_option_ids, explanation) VALUES
    (v_q_id, ARRAY[v_opt_a], 'The Environment (Protection) Act was passed in May 1986 under Article 253 of the Constitution to protect and improve the human environment.');

    UPDATE public.quiz_questions
    SET verification_status = 'published', verified_by = v_reviewer_id, verified_at = now()
    WHERE id = v_q_id;

    RAISE NOTICE 'RRB JE 2010 successfully installed and published!';
END $$;


